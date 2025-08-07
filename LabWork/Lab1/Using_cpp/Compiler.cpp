#include <bits/stdc++.h>
#include <fstream>
using namespace std;
class error
{
private:
    string type;
    int line_number;

public:
    error(string type, int line_number)
    {
        this->type = type;
        this->line_number = line_number;
    }
    void print()
    {
        cout << type << " on line " << line_number << endl;
    }
};
bool is_operation(char op)
{
    return (op == '+' || op == '-' || op == '*' || op == '/');
}
bool is_assignment(char equals)
{
    return (equals == '=');
}
bool is_semi_colon(char colon)
{
    return (colon == ';');
}
string add_spaces(string code_statement)
{
    string temp = "";
    for (int i = 0; i < code_statement.size(); i++)
    {
        if (is_operation(code_statement[i]) || is_assignment(code_statement[i]))
        {
            temp.push_back(' ');
            temp.push_back(code_statement[i]);
            temp.push_back(' ');
        }
        else if (is_semi_colon(code_statement[i]))
        {
            temp.push_back(' ');
            temp.push_back(code_statement[i]);
            break;
        }
        else
        {
            temp.push_back(code_statement[i]);
        }
    }
    return temp;
}
string remove_extra_spaces(string code_statement)
{
    string temp = "";
    bool last_was_space = true;
    for (int i = 0; i < code_statement.size(); i++)
    {
        if ((code_statement[i] == ' ' && !last_was_space) || code_statement[i] != ' ')
        {
            temp.push_back(code_statement[i]);
            if (code_statement[i] == ' ')
                last_was_space = true;
            else
                last_was_space = false;
        }
    }
    return temp;
}
string format(string code_statement)
{
    code_statement = add_spaces(code_statement);
    code_statement = remove_extra_spaces(code_statement);
    return code_statement;
}
string get_first_word(string code_statement)
{
    string temp = "";
    for (int i = 0; i < code_statement.size(); i++)
    {
        if (code_statement[i] == ' ')
            break;
        else
            temp.push_back(code_statement[i]);
    }
    return temp;
}
bool is_declaration(string code_statement)
{
    string first_word = get_first_word(code_statement);
    return (first_word == "int" || first_word == "float");
}
bool is_print(string code_statement)
{
    return (get_first_word(code_statement) == "print");
}
bool is_digit(char character)
{
    return (character >= '0' && character <= '9');
}
bool is_alphabet(char character)
{
    return ((character >= 'a' && character <= 'z') | (character >= 'A' && character <= 'Z'));
}
bool correct_variable_name(string var_name)
{
    if (!is_alphabet(var_name[0]))
    {
        return false;
    }
    for (int i = 0; i < var_name.size(); i++)
    {
        if (!(is_digit(var_name[i]) | is_alphabet(var_name[i])))
        {
            return false;
        }
    }
    return true;
}
bool variable_defined(string var_name, map<string, string> &var_type)
{
    return (var_type.find(var_name) != var_type.end());
}
vector<string> separate_words(string code_statement)
{
    vector<string> words;
    string temp = "";
    for (int i = 0; i < code_statement.size(); i++)
    {
        if (code_statement[i] == ' ')
        {
            words.push_back(temp);
            temp = "";
        }
        else
        {
            temp.push_back(code_statement[i]);
        }
    }
    words.push_back(temp);
    return words;
}
void error_undefined_variable(string variable, map<string, string> variable_type, int line_number, vector<error> &errors, bool &no_errors)
{
    if (!variable_defined(variable, variable_type))
    {
        error variable_undefined("Undefined variable " + variable, line_number);
        errors.push_back(variable_undefined);
        no_errors = false;
    }
}
void error_missing_semi_colon(string semi_colon, int line_number, vector<error> &errors, bool &no_errors)
{
    if (semi_colon != ";")
    {
        error missing_semi_colon("missing \';\'", line_number);
        errors.push_back(missing_semi_colon);
        no_errors = false;
    }
}
void error_invalid_assignment(bool &no_errors, vector<error> &errors, int line_number)
{
    no_errors = false;
    error invalid_assignment("Invalid assignment", line_number);
    errors.push_back(invalid_assignment);
}
bool is_constant(string constant)
{
    int decimal_count = 0;
    for (int i = 0; i < constant.size(); i++)
    {
        if (constant[i] == '.')
        {
            decimal_count++;
            if (decimal_count > 1)
                return false;
        }
        else if (!is_digit(constant[i]))
        {
            return false;
        }
    }
    return (constant[constant.size() - 1] != '.');
}
int main()
{
    int line_number = 0;
    string code_statement;
    ifstream ifile("input.txt");
    ofstream ofile("c_code");
    map<string, string> variable_type;
    vector<string> output;
    vector<error> errors;
    output.push_back("void main()\n{");
    while (getline(ifile, code_statement))
    {
        line_number++;
        code_statement = format(code_statement);
        vector<string> words = separate_words(code_statement);
        bool no_errors = true;
        if (is_declaration(code_statement))
        {
            if (words.size() != 3)
            {
                error invalid_declaration("Invalid declaration", line_number);
                errors.push_back(invalid_declaration);
                no_errors = false;
            }
            else
            {
                if (!correct_variable_name(words[1]))
                {
                    error incorrect_variable_name("Invalid variable name", line_number);
                    errors.push_back(incorrect_variable_name);
                    no_errors = false;
                }
                if (variable_defined(words[1], variable_type))
                {
                    error variable_redeclared("variable " + words[1] + " redeclared", line_number);
                    errors.push_back(variable_redeclared);
                    no_errors = false;
                }
                error_missing_semi_colon(words[2], line_number, errors, no_errors);
            }
            if (no_errors)
            {
                output.push_back(code_statement);
                variable_type[words[1]] = words[0];
            }
            else
                output.push_back("Found error!");
        }
        else if (is_print(code_statement))
        {
            if (words.size() != 3)
            {
                error invalid_print("Invalid print statement", line_number);
                errors.push_back(invalid_print);
                no_errors = false;
            }
            else
            {
                error_undefined_variable(words[1], variable_type, line_number, errors, no_errors);
                error_missing_semi_colon(words[2], line_number, errors, no_errors);
            }
            if (no_errors)
            {
                if (variable_type[words[1]] == "int")
                    output.push_back("printf(\"%d\\n\", " + words[1] + ");");
                else if (variable_type[words[1]] == "float")
                    output.push_back("printf(\"%f\\n\", " + words[1] + ");");
            }
            else
                output.push_back("Found error!");
        }
        else
        {
            if ((words.size() != 4 && words.size() != 5 && words.size() != 6) || words[1] != "=")
            {
                error_invalid_assignment(no_errors, errors, line_number);
            }
            else if (words.size() == 4)
            {
                error_undefined_variable(words[0], variable_type, line_number, errors, no_errors);
                if (!(is_constant(words[2]) | variable_defined(words[2], variable_type)))
                {
                    error_invalid_assignment(no_errors, errors, line_number);
                }
                error_missing_semi_colon(words[3], line_number, errors, no_errors);
            }
            else if (words.size() == 5)
            {

                if (words[2] != "-" | (!(is_constant(words[3]) | variable_defined(words[3], variable_type))))
                {
                    error_invalid_assignment(no_errors, errors, line_number);
                }
                error_undefined_variable(words[0], variable_type, line_number, errors, no_errors);
                error_missing_semi_colon(words[4], line_number, errors, no_errors);
            }
            else if (words.size() == 6)
            {
                error_undefined_variable(words[0], variable_type, line_number, errors, no_errors);
                error_undefined_variable(words[2], variable_type, line_number, errors, no_errors);
                if (!(words[3] == "+" || words[3] == "-" || words[3] == "*" || words[3] == "/"))
                {
                    error_invalid_assignment(no_errors, errors, line_number);
                }
                else if (!(is_constant(words[4]) | variable_defined(words[4], variable_type)))
                {
                    error_invalid_assignment(no_errors, errors, line_number);
                }
                error_missing_semi_colon(words[5], line_number, errors, no_errors);
            }
            if (no_errors)
            {
                output.push_back(code_statement);
            }
            else
                output.push_back("Found error!");
        }
    }
    output.push_back("}");
    for (int i = 0; i < output.size(); i++)
        cout << output[i] << endl;
    if (errors.size() != 0)
    {
        cout << "\nErrors:\n";
        for (int i = 0; i < errors.size(); i++)
        {
            errors[i].print();
        }
    }
}
from app.db.connection import get_connection


def list_patients():
    connection = None
    cursor = None

    try:
        connection = get_connection()

        cursor = connection.cursor(dictionary=True)

        query = "SELECT * FROM patients ORDER BY full_name"

        cursor.execute(query)

        return cursor.fetchall()

    except Exception as error:
        print(f"Erro ao listar pacientes: {error}")
        return []

    finally:
        if cursor:
            cursor.close()

        if connection:
            connection.close()


def get_patient_by_cpf(cpf):
    connection = None
    cursor = None

    try:
        connection = get_connection()

        cursor = connection.cursor(dictionary=True)

        query = "SELECT * FROM patients WHERE cpf = %s"

        cursor.execute(query, (cpf,))

        return cursor.fetchone()

    except Exception as error:
        print(f"Erro ao buscar paciente por CPF: {error}")
        return None

    finally:
        if cursor:
            cursor.close()

        if connection:
            connection.close()


def create_patient(
    full_name,
    cpf,
    birth_date,
    gender=None,
    phone=None,
    email=None,
    address=None,
):
    connection = None
    cursor = None

    try:
        connection = get_connection()

        cursor = connection.cursor(dictionary=True)

        query = """
            INSERT INTO patients (
                full_name,
                cpf,
                birth_date,
                gender,
                phone,
                email,
                address
            )
            VALUES (%s, %s, %s, %s, %s, %s, %s)
        """

        values = (
            full_name,
            cpf,
            birth_date,
            gender,
            phone,
            email,
            address,
        )

        cursor.execute(query, values)

        connection.commit()

        return cursor.lastrowid

    except Exception as error:
        if connection:
            connection.rollback()

        print(f"Erro ao criar paciente: {error}")
        return None

    finally:
        if cursor:
            cursor.close()

        if connection:
            connection.close()

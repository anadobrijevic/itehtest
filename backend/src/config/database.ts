import "dotenv/config";
import { DataSource } from "typeorm";
import path from "path";

const dbType = process.env.DB_TYPE || "sqlite";

let config: any = {
    synchronize: true,
    logging: false,
    entities: [path.join(__dirname, "..", "entities", "**", "*.ts")],
    migrations: [],
    subscribers: [],
};

if (dbType === "sqlite") {
    config = {
        ...config,
        type: "sqlite",
        database: process.env.DB_PATH || "chat.db",
    };
} else {
    config = {
        ...config,
        type: "postgres",
        host: process.env.DB_HOST || "localhost",
        port: parseInt(process.env.DB_PORT || "5432"),
        username: process.env.DB_USERNAME || "postgres",
        password: process.env.DB_PASSWORD || "postgres",
        database: process.env.DB_NAME || "chat_db",
    };
}

export const AppDataSource = new DataSource(config);
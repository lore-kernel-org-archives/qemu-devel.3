Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B76606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MaX7VB2w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe91k-000479-Ig; Thu, 17 Dec 2026 05:48:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe91j-00046t-PZ; Thu, 17 Dec 2026 05:47:59 -0500
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe91i-0002GE-75; Thu, 17 Dec 2026 05:47:59 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B7r4dY0AQnp3LhjqbtEBkLOOhl7Iu+wD5V0exmQxaYnAJWrMfghK4unwGWsC6Qfhaji5vJ9JOzdGKw00kEtHSRlpjP3sUdwQnLJg6tNB39/O84Kc0QSW6rvliYlrXSOCyqEXKkdLLqnlswP4AAdg7gp6KttCuKZe3aChGDMiObyImUjs0XAq7XUlxdU+yqJ98HtIWKy1Mz66W6JG+EnTKOFSIxZYUW9B5u/dxinhGIcwsUhMtX85rkcTAC+zqouXa+8E2MbidNtGSFedBGObn9k/uzb3NPynwRc2dznhfo9aOuLzfdDTT+BadFOUAk8rz3Vg3uROrsrj4XdSc7DfaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3HHmO6U6UNMxZ/8vh2Nsuujg9bg8nAvKJN2XTVlNzKM=;
 b=i5+DmjeECG+1EddaQjrAieYGsB+QrGMTRCx3vEm2+c3qGYYnrGwwsHADolK9DF9SAArWoJCxuWK88smBDIlNhznakx+ZeauJKOkUIs62CkJtfHd6S7JLfJ22IR3PRPe2UFYVgXvNLk0m3rWQ8Tb4wE/uuMBkpcZDoVP0Du5vO907dzPac8hn0IV2FTXtQmc3g/StPJ8nxE1U3Ff17pz8AVPLHrQCbhwSRKWNRJBoZskeO8DZPNMftRq6bLN9NHSyW6+xA6twKNBsmsa7gK7Er2ING/eWFLBLg8seDQSeFyWHB2nGRjFjmD3HVC0KSNtG3+eSb99s3yOzGf/ZEfMiPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3HHmO6U6UNMxZ/8vh2Nsuujg9bg8nAvKJN2XTVlNzKM=;
 b=MaX7VB2wIF8MgNBDBFlSurYlw7fz4i992LeIE+mzXsSAdQzhqHZB1LufiKYfaKiTzBQPPApMZAfqyBNH65fr3CR1TYMu5KZuqIKU2Auz5ZM2jBuz2+b/S1IrAjwgqC/qbZB8Fdvx1KQwLSBS6bz3kpUy/BZtVQlEPPRJjXBmbytofnJnNmOg9vBDWS3C9xc1R4UqO7LwcMvpM1/IRVcK4x/7JP7Ja2cz/IfbIlLiFdvJVwRHLB737+IB6PJ3474gY6TVh80ouJloMg7oveUYUYQXR0uBvrF+V8x5mp8mNgiFRyLoA3mo9tKfoZjQflVks6D+xXoqG9oZn8EtaBGBAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AMBPR04MB12205.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:47:50 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:47:50 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: radu.pascale@nxp.com
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, pbonzini@redhat.com,
 peter.maydell@linaro.org, marcandre.lureau@redhat.com,
 pierrick.bouvier@oss.qualcomm.com
Subject: Re: [PATCH v2 0/7] Add i.MX95 machine and EVK
Date: Thu, 17 Dec 2026 12:48:46 +0200
Message-ID: <20261217104846.2405371-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0102.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9c::16) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AMBPR04MB12205:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0da2d5d-9645-40f0-a64d-b4f77a12e1cf
request-id: 6ba33a95-ce3b-4556-1367-08df5c2b31fe
X-MS-Office365-Filtering-Correlation-Id: 6ba33a95-ce3b-4556-1367-08df5c2b31fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info: iwfs7Qby7gtAn9qbNhJfSRgm2HBeu3ijTMiaxxv+6l1rSZXN5gnHH/wTPeKHTN1yosXog6cac1oUHNSQzghj/vXUS+egF7PfU9VOWO4S5LHDrDtBqEJ7mdGKz7ZnqlcNHeUpKuAvXoJ6ePmFHISDyyZTELLrtW3x2RSrgLhwgnGKrT54eknfGT/H2N2JJcrkGicaaDte+50NZYI0v7smIYT7CNom68Y4YLmQi4avoMCcnKJJSxzNdqGGc5N8Y+R1mXNrm2h5Iu1QuCcuoApduW+3C0PW7mnGNKW7kgrdpYzaioNgeJU3degYJ/Zym/sD7GqMFS84fwJzvTFi/rDF7+1iI852N1msEyL3XBAUJ95I64MN4PJZuE0C1VoH7iH4yLfqZO2E2QzUI4QjJNJdi7t8VoM14OaBOo6fLq0cFHKYxap15dpJABcU//SuGBYT3HS8aep7yl3pKJPKhF/rkjXYsL9IqReJuW29JMUO9fxV2WuSN3bNB4Ha56M2WdSRz4IPWBfIPgtIrTRBUQMDxA5e51PzHEIOcBM3bVuHfNtW8TsjvhuyWkEPDr9smTFZ9BmHFRwPIFlMSO7pNnpH0KnfVDWJr39xPtRazpLxfgEGTRkyu6tIrnhlmlVjki+gcLamZRVpRGHRbY+6Ne+WVQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5ectc7qedNW5cG0+GaS2jgk9hJSS4YZV7uiUFqP0FsSnDWmpnZIZkJLgY4ml?=
 =?us-ascii?Q?obw7Kx229Px8b/i1RF05oM5aX+hY1peGomAUbwImt8tCROCL0tFwutw3F8IF?=
 =?us-ascii?Q?lKwYriFpF1ZcEpGWFUUfUSbEpbLi6KvwWktCUQNNpI222ed6uteo6CZTu7TK?=
 =?us-ascii?Q?8Z+KFX26enx1c2HXhx6rjb9T/+npsj7n7x1UAXCDHALLrczAIx7KgrzQbaVr?=
 =?us-ascii?Q?jo/JtmmNUVh58iMcnWBiyyWpjyvEgIUc1i5+9z9qD+4HvOFRAvhK8BmkB/HC?=
 =?us-ascii?Q?1ndzQU72vGxLa6kPoeIY+fZEb4MUSNE+fPArOZHMc2vaQfWAi6wAEinS2s8c?=
 =?us-ascii?Q?mfpglh8lMasr56g24n+NkH2qngQWw4/8Lha/S5SevjRNc8/MmJyVTcgaSCpt?=
 =?us-ascii?Q?sBG5HSaN68J5zi8VnAoyQa0AcMiZg2VrmJP5DHwI6F00WN7nk2+rcB1kbsyO?=
 =?us-ascii?Q?fflKE9xCNCOR+iw/rpUPvR+LbApSBM3wzUCl5sAEbFP5AgVovlNTGyjYvXKG?=
 =?us-ascii?Q?qGp6jdT2ed6P4Imh2+KuZDHkr8gYHvWbzM8rDccroilFmpTRW/lpm0HvL/iX?=
 =?us-ascii?Q?yDYXG18HX4Ld0OU9VoEIL2CwivH50JFRZwUbDTMcjXDifJuM0x2wGFD2pVmL?=
 =?us-ascii?Q?ITnc0CHWpEfU0EswhNlVeyIKMG1GTNIgYuxXdK3n6XCQuXm1mGCsGWNarC/w?=
 =?us-ascii?Q?Y2wET0VqHnL761c7yx4HYRn2PhbC2a19zyuPPw/MddjRnSnrGveG6jafM01e?=
 =?us-ascii?Q?yZ4UHBiSxzzsJYjHI6ZM0ywWrnl9xLth2IwRpv2LFMHYGQzHejkA313RHNSS?=
 =?us-ascii?Q?3B1XQ/r5mqL/TQzerfRoqx0CkSHrPwSFWaYrbqDeOjmW9MX3e8avV4QSgTaV?=
 =?us-ascii?Q?UJzO4sIcrHa+PwAZ2yTYYJnU15kIGgjiqXPdOy8COrW7cm1moZf3d1xpvAek?=
 =?us-ascii?Q?vgg8N1xqa09futBt9TYioyEyeKstqw+BOxA0hmKhU7RwbcwoFftiXA5JZ0uc?=
 =?us-ascii?Q?tlWK7NFpeHM+ljyV8/chm3O69JfCAsCfYh5ROlRMZ9zG1pIOlg/KneVGeNPv?=
 =?us-ascii?Q?wj+k70a9lNW1O3bFjYGJQ8evyP/McoEqpsDaWIrYmKZ0VoNkigQ6ILp4v2bP?=
 =?us-ascii?Q?CZcUE+m2LFCPWOB+t+DdxqAPI4YzZQ3lF57GXlB2uGyVEt+TIdN2wR2WrIKh?=
 =?us-ascii?Q?IjnU8L9Eg+WwMJrONbMnkgu30tQfAwC8XoMSTfRlrlD9MItBwIcGM/9XzBpj?=
 =?us-ascii?Q?8w8dt+sXKdysjhNQqASVvYhP4YQWy/FIS1RiPeoKJH7cvfkjH1tJRYitCPgC?=
 =?us-ascii?Q?u4lDdI1Eto3T6gq3WVsBPhuEafOmpFWTMef6I+p0y/wz5fxPRt1/3JT3AQS7?=
 =?us-ascii?Q?aOV2nwrc3EjOg0YRw04KeCyOY4ybHt47k2Raq/SZRQDczMBA9e4Z34pjBVFT?=
 =?us-ascii?Q?GiQcKqeoUXo1qlYKluADEmdjMV3Ix5Me7r5mVpiIkNTzvmnp34QZcY62XAg+?=
 =?us-ascii?Q?S6LX92NQ7UCS4c+S9KEc8P8cPgxCkZezdXjVMaBf8fznXw8i7ESDX40Poo2S?=
 =?us-ascii?Q?vTLvg4aNLm0KqyQjdNw74teAFEJXR599ffsW2vdCVaxL/64CC2p9f2KTA07b?=
 =?us-ascii?Q?kRoZWJUp8Po98DQ5FYnjhaQnu44l1/NfX14RxuXJBP9AQoCUz3FKL/wIevA6?=
 =?us-ascii?Q?241Oy+K8eGA9WfJULXdRYYpyQ/P4Nl5E+vI4K6jj+4t/wqCc5gRJizXZcUYS?=
 =?us-ascii?Q?CKJbPqefVQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ba33a95-ce3b-4556-1367-08df5c2b31fe
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:47:50.2986 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8nXiIXWz4DmQhdOLAv0pjpB/nRW9sKlDHyAUlaJ9MsN0WC/hnqsG8Un7rls3YXFfiUAM439LNZ4oiFL1Hw1xxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12205
Received-SPF: permerror client-ip=2a01:111:f403:c200::5;
 envelope-from=radu.pascale@nxp.com;
 helo=DUZPR83CU001.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry, forgot to include the CCs in the cover letter.


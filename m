Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51152606A320
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=PK84DJKQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5zy-0001M6-H1; Tue, 08 Dec 2026 19:57:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zs-0001LV-Vd; Tue, 08 Dec 2026 19:57:30 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zk-0007au-5K; Tue, 08 Dec 2026 19:57:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ujU+J93feR4eS1e5pi5WVozb73iZODZiHf/MwdTvKFmOmooKM/ZkzYOC17eNhez3VT+Vn99XoKNkESeNAE8j2r9VgnagarsFswWXWOvnaSIg/NRFUVKTEU2mYba7UEDrS9/8G+UoQ+wToNfL7mDtsW9Bd0rY6eWFHKMkc4Y/vpIg4oiW47eMniwH+QoXhfHl3z46QdspJJb0+NyN7gueUmmEsXPxH/hv5kpe2ERUpdUzbXbndFNaVHU6HVu9PlH80zrDPQasbtXGeVGrJBG3vYQCOeueddl1IQNVZswTQjNMXjVXjJ3VRaujiKVbmC/X9bTzoHgpNHkuL2hLAmmuhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LjETxRbAEgYw+ucLJZ6ce9NrGNsknAlP+1aHCJa5YoA=;
 b=qvDigo3DEZcsmGvrlZx9dzo38ioOf6GLPVb8sC+coXW5sX+RMdSt87ELn9bp3f62FnG4x2TKRLXMsa8m+RcMSvshS4BdN1jTFhkHAzF+HCsOGcoMSXtSDhx513j56nvw8gulTl+X1Ghu5/4amOX6mA0Kda355vPokS3rhpYdldT5rdKIMs0xxVz+5wE5GlMUdizz6cNuQFg40REjYUWnf+mTcFGTMMyopAYydltVYMiYJMAWzpdXMmXtlt9dB7ul8D6J172YsUq8QI2dyHIFBPkqHGFjq1r+19ywC/IrjAAY49cMSIM9IQe5kgWzOaxAG2mxCsfkrnJ22G1SQDH0cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LjETxRbAEgYw+ucLJZ6ce9NrGNsknAlP+1aHCJa5YoA=;
 b=PK84DJKQN8T06W2BqOUob0rJWi1YjKTb2LyaVYsRbTihACKajOgJGysIyr9Qag99b4QG6qw/7Ur0xWpYxe5oE0931f0IuBS4gJF1CSND/NQrGjVFC/jPk/Qo4+Gv8VGD0B8bArk+7y6rirMCBtNxmAqdpBmNAU8PksT3CoFWbiNBOcqBohkuvH2CoHQlxg38EREkXHWAtDnlBRSCE/TLWCEA+YVcN38b+djp8TUyOBIRUH/2NYXVMtVRKV3AOeFSfjkFOeypn/uCgsCTyLuyYaGm+heiYVwrQLesXzlfVbUb8c0HxWwY1viqZ9OB9mPNJmojSj/bZXpo8GOWamsZKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SI3PR02MB9483.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:11 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:11 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Fabiano Rosas <farosas@suse.de>,
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v2 08/12] tests/qtest: Cover SST AAI word programming
Date: Wed,  9 Dec 2026 08:56:28 +0800
Message-ID: <20261209005639.2765223-9-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209005639.2765223-1-bin.meng@processmission.com>
References: <20261209005639.2765223-1-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY6P301CA0023.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::15) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SI3PR02MB9483:EE_
X-MS-PublicTrafficType: Email
client-request-id: 381e4fa9-26f8-4c1d-809b-402da1a48e8f
request-id: efb05b63-a9a9-4fc1-4182-08df558f5b3b
X-MS-Office365-Filtering-Correlation-Id: efb05b63-a9a9-4fc1-4182-08df558f5b3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|1800799024|376014|366016|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261022105027099003|261021121427099003|261026140227099003|261022075727099003|261009223027099003|261022113327099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: g/VQin4UFFTx7ghEY1QqCdquZC7tNBGWw1V/LqGokUe6SjXM8j9Fno4WU2CwapUxqplyWjBvAJ7ByqIr+n9EYxo2TQJeIm3xOCErJKG0YKsJoL+93vX1ST94TTh5POAjFo+32oz7E3Q8MWA0f1SMCKjQoBH4uiHOaPXcydMpCKhYzhJ8xb/shgBT1H0JJmshyVRbwj+WFEbPWJAQNj6ptq+3MQ9KIENYGtWH7OWtU5h7fJ7qW6FrqppPifbL7T2txc/sX6X4cXX+ljv+TenANQHV90xSvqM6qMFY0Z112tNGeTtv/pKGFlWZc6COSzYkjhobyvRagdxTu22qKhMM5ETqQglCvpMi/XXLVPNmOLzTfy5wyecNGCBHUqMU5Us7CGWj/O5yUA+BPMaPUjYGeAtPOU4NRTuinSpUGV5K0op8UUn1RbQam6bvAINmY7JNR/aiutSX8IN/eflWnIkTN+Sb4ydGufHqd25ua/aPhusfqgbLzsrzzmPdXI3xYTfC6SwmddDW7SnV+I8+sds1vByKgyUBpFm805C6NV6Gattk4ep4/iubtGLUP+WtPPZaGpCa9kZzMwHCtqFsEYTxJ6Suet1u4VltwoK2rKRZpQC6hbrcurSduSaA/eqlR6DZKuNnmIhLtEEtSYpObLM+vnYWmxBum3p1nSBcd2QcZw8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(1800799024)(376014)(366016)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261022105027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022113327099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(22082099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZWNaQm9KMi9OQ2VCcEluUkJjbk9kRVVEU2Q3Z2NxNUQ2eTEyWGNoSkF1RWdM?=
 =?utf-8?B?bmFlNWFUNFdyelRRYzd4c2N4cys2SlNxeGt3eGFBUThRR0hjUFptb1A0S0ZN?=
 =?utf-8?B?aG8wc0Z6N3dLdXNhUlRLYVNYclE3MXVQRzB4MVQvc3d2OEJyNElFNGVkaEYy?=
 =?utf-8?B?NDIvSTFCaG5iUm02dkRnc1Fob29tVmFkTFlWV0lMWXM5LzltL3ZQQXdFODRD?=
 =?utf-8?B?OWVwUTA1OFNmWFdNK1FKQmRSOWtUNUVqMFhQMWhYcHpzc24zM0hvQnFXWFA2?=
 =?utf-8?B?TmVNUVllNjlkVWV3TmtUaVE1RENrbUZqejBYdnhtMHlrdVhSR2hsR3ZMaXlI?=
 =?utf-8?B?ZEJyLy9KdmRzRWxIK1Fia1BOTFBNTXNaWjlGUlE5ZDlKMkRFalZ1bndvL2RJ?=
 =?utf-8?B?K2ZucDU1SEV6VnhZbXVFSE5KOEcyVXFqK09wOTlzbnVVWk82b3Bya0t1ckVh?=
 =?utf-8?B?NUE3OHdlTXd0Zmw3dURmMnNTN1RscC84VlhLQTBaMjFmb1dIdmtCRkUvQ1Js?=
 =?utf-8?B?TExlTEVvVUczVmg3WGQ2VHFTMUpWbkZ6d245eEpHOElFVnJVR3lId2tpajFE?=
 =?utf-8?B?SHNvUkJPMWpTRlBWc3VQL1VveGVJSjRKQkdlZFBlOEdua1ZlNGVGSjRUN25K?=
 =?utf-8?B?eXFMOUUyblJkVzNHN29TV0VDalN1SVhiOFVrNDQ4Z2VmdGo5dXUxVVNVNWpC?=
 =?utf-8?B?bVNIcDRBd2JtcmVrZC9veVU0RDM3SnVVbHM2VEpQaXh3d0tYWTZMV1pvb0Zs?=
 =?utf-8?B?VkZMUUVSSWFxbWpIak44NFJSU09XZEhCSEdVNTIxNzM4L20xZUgxUjFsQ3lv?=
 =?utf-8?B?WDlwSlRDVWFnM1FEem9qaW9ObzJzRlhtdFpkaCs1RUFWSkZsQ1MwRCtrVldy?=
 =?utf-8?B?YmlUMXBWWEVCZ0NjQUZDL0tsVUxoTnBwZGp2TXJXOStVYTZrWlpKdUw5YWpr?=
 =?utf-8?B?TnlJYU4zajdXd0R4V093Wi9GMlQ4dFJGMFpYcWVnYk54U2Vva2E2NEFMaXpW?=
 =?utf-8?B?NWQyVW02Z0lIQm9kazhiK2JPdVdSdFNURUt0L3ZjYkc2ODRhZDQ5M2prNnpz?=
 =?utf-8?B?RmZVQjBtR0hNYzFkeGV0eG9YdEtwWjhXWnV5RUJZRGRERndkMHozdnk2SlFm?=
 =?utf-8?B?TklGVnphZWV5dnlxdXJBWWVzb1VFcGhBKzVLUnJCM2NmUXJaNXZKSjVmSnRs?=
 =?utf-8?B?VG9BN01XS0o3OEhGeks3d241LzVxRzVrYWZHMmxET1V2WGZPYVR4SU1xWHhm?=
 =?utf-8?B?SXJCcjJLVFRpazNMMzNzMTg4OFZWN2hsb2V2dFZTazBwejdLQmxRaW5RRkNK?=
 =?utf-8?B?UXc3aTdJSitpWGFqV3B6a1JubFBXUGkzNzBOL1hMcVhiS3I2bUllQlR3OGp0?=
 =?utf-8?B?QVZwWFNONXIvRlYwazJhUE5pSVBMOTRsd0kxOVZMdllYR3lzaGdXUzNZcFRV?=
 =?utf-8?B?SU5FajE5MVJYbEdWRTZyR0RCOGFIRDVSOVh6RWwwTFlRVnMzMENtbXhhYkp1?=
 =?utf-8?B?bDJnRFYxUlZGV25iVE16djFKWmdPQUNmRi96TGFhSVkyWEVDaWcxL0ZrQldX?=
 =?utf-8?B?ZWlkeGlQUTgxRjdCVTZadTFpdXlqaHhaczlIbzJOUTByaVY1aThOb1hwdWZz?=
 =?utf-8?B?S2dyRVB0cmswUW52WTFGR3FuSkcxUjh4bkpNb0NYL3pqQmh0OU9rQ096UmM5?=
 =?utf-8?B?VmU5NE1FTG9raFFUZGZ3WVQ2UUthejBjWFZrQlhTSG4yd0N5ZW4ycnBUTmVL?=
 =?utf-8?B?S3YwekMvdW5PYyt4UEt3Sm94cVZSbkpwa2dXeVlzRklNYWp4aGFORmNBYjZN?=
 =?utf-8?B?UGpIR2ZuT21kYnVHRGk1Q2FDWFU5dXkycVRaVHNHYkVIRHQ4ZDNwUVIwcms5?=
 =?utf-8?B?TUFCNXpjc3ZLQzhCVkliNk9vZGszaWw1b25rSFdBZEIvMjZ1Z1dNdXYreGd1?=
 =?utf-8?B?MFV6Q3QwdDI4eW9nK2JaMXBUamV4Z0V5NkdvUDl1ZDNiTGVCNmhsa0ZOUnM4?=
 =?utf-8?B?dStsVGY0d051MlJaTUFmanBTQWlYeHIvSi9iM0Z4R2lGV2RiSXBhd2UvNGVY?=
 =?utf-8?B?SkpLc2hzMmtjalJ5bkk0U1NKcEM0NmZDZkplS1lrU2wvaFlOcy9sVEhEVWJj?=
 =?utf-8?B?RlpzbkQwWEptUlU2dytSNEV2dkJwQ2MrMGVaRWlyV3hoc2hPQjBScE1Pdmhm?=
 =?utf-8?B?R3NvdUVGWXgvT0JHT0pQemR3aFFVUFo3LzI0QWhlYm5JSk40V2l0SFF5bGN1?=
 =?utf-8?B?ZFNwYXZhbUFaSFp4dWVIdy9NeHd5QXB2MGd0T0RrNFArZUtOejByblE3OTBr?=
 =?utf-8?B?V0JLMVVFTUpFNWpSTXRmNW40ckhaeVNHUHJVYVpJejNHM0FpQkdqeFhYdXNH?=
 =?utf-8?Q?sukMYYWaiKaNd4kI=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efb05b63-a9a9-4fc1-4182-08df558f5b3b
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:11.0318 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NbCo8Nw2tGhw7891WOZQf4WYm1WibnuhKA8p7vi07VTsbtbDQR4/ZiokEZpaeFd89eN7NEQB7LFKZcztnkxsHm1MEOwlJaumXsFNSKSyaYE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI3PR02MB9483
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=bin.meng@processmission.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AAI programs a word at a time and retains the next address between
transactions. Changes to ordinary page or byte programming must not
alter this sequential behaviour.

Add a standalone case for sst25vf040b. Program two consecutive words
across a 256-byte boundary, exit AAI mode, and verify the data and
adjacent bytes.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

 tests/qtest/aspeed-smc-utils.h |  2 ++
 tests/qtest/aspeed-smc-utils.c | 35 ++++++++++++++++++++++++++++++++++
 tests/qtest/aspeed_smc-test.c  | 10 ++++++++++
 3 files changed, 47 insertions(+)

diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
index b61cf8ec56e..4897aa0aa39 100644
--- a/tests/qtest/aspeed-smc-utils.h
+++ b/tests/qtest/aspeed-smc-utils.h
@@ -49,6 +49,7 @@ enum {
     DOR = 0x3b,
     QOR = 0x6b,
     PP = 0x02,
+    AAI_WP = 0xad,
     WRSR = 0x1,
     WREN = 0x6,
     SRWD = 0x80,
@@ -78,6 +79,7 @@ void aspeed_smc_test_erase_all(const void *data);
 void aspeed_smc_test_write_page(const void *data);
 void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
                                  uint32_t page_size, unsigned int addr_len);
+void aspeed_smc_test_aai_program(const AspeedSMCTestData *data);
 void aspeed_smc_test_read_page_mem(const void *data);
 void aspeed_smc_test_write_page_mem(const void *data);
 void aspeed_smc_test_read_status_reg(const void *data);
diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index b3414793cbf..2426885643b 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -475,6 +475,41 @@ void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
     }
 }
 
+void aspeed_smc_test_aai_program(const AspeedSMCTestData *data)
+{
+    const uint8_t expected[] = { 0xff, 0x12, 0x34, 0x56, 0x78, 0xff };
+    uint32_t addr = data->page_addr + 0xfe;
+
+    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, WREN);
+    spi_ctrl_stop_user(data);
+
+    for (int word = 0; word < 2; word++) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, AAI_WP);
+        if (word == 0) {
+            flash_write_addr(data, addr, 3);
+        }
+        flash_writeb(data, 0, expected[1 + word * 2]);
+        flash_writeb(data, 0, expected[2 + word * 2]);
+        spi_ctrl_stop_user(data);
+    }
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, WRDI);
+    spi_ctrl_stop_user(data);
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, READ);
+    flash_write_addr(data, addr - 1, 3);
+    for (int i = 0; i < ARRAY_SIZE(expected); i++) {
+        g_assert_cmphex(flash_readb(data, 0), ==, expected[i]);
+    }
+    spi_ctrl_stop_user(data);
+}
+
 static void test_read_page_mem(const AspeedSMCTestData *test_data,
                                read_page_mem_fn reader)
 {
diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
index b5ba981440a..22ae7128b28 100644
--- a/tests/qtest/aspeed_smc-test.c
+++ b/tests/qtest/aspeed_smc-test.c
@@ -308,6 +308,15 @@ static void init_flash(AspeedSMCTestData *data, const char *model,
                          options ?: "");
 }
 
+static void test_flash_aai(void)
+{
+    AspeedSMCTestData data;
+
+    init_flash(&data, "sst25vf040b", 0x1000, NULL);
+    aspeed_smc_test_aai_program(&data);
+    qtest_quit(data.s);
+}
+
 typedef struct FlashPageTestData {
     const char *model;
     uint32_t page_size;
@@ -354,6 +363,7 @@ int main(int argc, char **argv)
     test_ast1030_evb(&ast1030_evb_data);
     test_ast1040_evb(&ast1040_evb_data);
 
+    qtest_add_func("/m25p80/sst25vf040b/aai", test_flash_aai);
     for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
         const FlashPageTestData *test = &page_program_models[i];
         g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",
-- 
2.53.0



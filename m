Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D59606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ovksmrrf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbd3I-0001MH-3h; Thu, 10 Dec 2026 07:15:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbd39-0001GR-5b
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:15:03 -0500
Received: from mail-northcentralusazon11013043.outbound.protection.outlook.com
 ([40.107.201.43] helo=CH4PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbd36-0006V4-PN
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:15:02 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQjN816zi8Vgb+EE/JsUVQ80KXZxMWOymAujQcux6pfNhZ2xsgcht52vwP2Cb4M4Ap9T93nGDQ11Ml7yN5Y2iwcNZvoZQ4O7UWWfwrJK1FN/tsfh+Zz4MxerieiCECsq4jx7J8JJeauSocN4V3x8ZrHGlrX6kof3xZfs4ZvidpqOHQmd34iJKiFnHlBqc6JfqqjfpSCyMBuDpx6ZczWVkRN89QPJq0UAJwXSEKBs3CdWwnEaEPOj8RSQkyaVirlrNEBtMaDQsvdLvlGslnCVdICewfXkGRjPgZxUifIt6J1eoWrfrDJFiZ0Fy7CbmbYslBGNj1+BtShNHx0zqyvVDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4up936memYK2jzKMExTzbMhUPIeNypBBt6mbjRqEjo=;
 b=aKbD2hpQ31LdMNfGxfv0fegCQ5JjeXfMVCAAO9Al3RAa5ed1K5GexylVlrQ8q0giq28Vw4trXcrx8ugIjURguUgWVZM3JyE+ZjOFRN4AjtBLIvq9NBNi7lJutrk4kvVoPIZug8lS50WijZfpTvqYshnTV0eyzwTCshUd1+HOBd1bFsXxq0+WH0H952YakAr9zxmczCJvnV6i0f1T9EhZXilZR9eKpADFH+XbOoFQ/pdjDV2k5Gb8NfIoRS5eGf3WO81F52w6mkGzc3nqr+fEugHjapYza+MzBUz9bmxH67bwpId0pmTRkOrus1eoaSW23+zxeyCtIY46acQPcj15hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4up936memYK2jzKMExTzbMhUPIeNypBBt6mbjRqEjo=;
 b=Ovksmrrf5E36hkLiOPBvTE1x5e0lx45h9MrNXCCb2/vnSij34HjCfa0O880whCUkFiqHf57ZDdMq3jBxnJsRra8VaNRrlYP8tbuq7aKiUDZWpdWX8w7MQMfCNG8zQZ99mHw810QCjP1TNkrWY3T74x9PxTvjVOvOu9hMIGLPYRy7e1uwXIMc3TZdMCLH8/xHmNvcEoggg+DbeIsnsfwhmbHH4vxgye7JIUHVG83guxiU7YnC2dDxOwYgc1T1kIN8ZwI98ulGLBel330Z3j4nZ5O8opcKqYCF591N/XlWHAaxabN0M4NlWBPiVdyVNSENXtrPqWJSrUJCQfze4GO9yA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by IA1PR12MB8333.namprd12.prod.outlook.com (2603:10b6:208:3fe::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:09:50 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:09:50 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, junjie.cao@linux.dev, anisa.su@samsung.com,
 linux-cxl@vger.kernel.org, farosas@suse.de, lvivier@redhat.com,
 pbonzini@redhat.com
Subject: [PATCH 0/2] hw/cxl: Honor DWORD mailbox Command Register writes
Date: Thu, 10 Dec 2026 20:09:38 +0800
Message-ID: <20261210120940.89231-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0014.APCP153.PROD.OUTLOOK.COM (2603:1096::24) To
 LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|IA1PR12MB8333:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e5567f6-394b-4dca-2d83-08df56b67db0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 4xHpjwDtuHOSk2XQWtkirWykC0Hpr9XctawlI04suoHDzI/+RDirpzHHxw46yeJczf+wpvjYkwI6s1Nj/TwCixTDB5hnSYqujX1RJ72+FenzpWxKC1NT9ot9hY9kJIz6/cm50K9ExKMLWMKDMNPIQVOOMBpFRZct36yvlM8OZA+kKq4a6zfehv7Od9hzOogpG+3Vw9GBwV4/5QLZ26SvdZvL9GEiZ3TOSezWIZkWIdnml594dqMgDbYSEheKareBPxZK/L5sDnIWQ0YmGo7VdhSN0PslgQSGZFM3S9CSsCjGqlxLPuvlnm+Fm2Q6ScrYAKYGXROxfrCKcIVaShWu81zA0olxWEEZqc+eTiH/koUhk4r3mC/gCdLMq2nNJo0AGiKeVjurUPesgZ5a3HHS5fhF5RvBcCFiFNCMTJPMkzQ3qMnC8hL8O/jRurqR1qFb2HgTUIVHdwg7IoLLMZTfsmPM8YfjiGJ1ky9clTCiuWPcGUgi5N7bJ3FB/qIcY8FCC4gPdy7wu6+2880oZ85fCPH5vOEtI8Lom9V6PN1UjVNk0RmwN2Zgu8fwyoTlJ41bLrBvV/G6AcZp+jkGnGz34P25uihtJSsk71TRoaHhJrT38QFLTg3HmKQEBPigfmsE2JmUb8+d+2dwogkoL6FhOTHCsFFH6lvAZRn/f7BWab0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+BaOMOeLilwVts9l2PapxTVd/ZmAteP24EteQcbRZpUV6lnxuqouEEenlDzp?=
 =?us-ascii?Q?CZEGds6v07KVMkQkm12yB9gTPD7cKt7xT4qMvvDRGhuxG5jcZv6rMXOR98E/?=
 =?us-ascii?Q?a0hkB/F2BeSA2iGDA3YK4+FxDxwN7kJCThKmgvoat6qrPJJkdczN5OQofjoK?=
 =?us-ascii?Q?5s9/3RApvsvJnqmEz88SNkozOhiIq0Ol+9I0fWCB5CYySDBElt4NxfqRI6tP?=
 =?us-ascii?Q?+9KAQEqsiT5MmZijLCKaKxtWIyXBo2rVAHXaEHRYImgTUw+ZmyHWqev2VYT8?=
 =?us-ascii?Q?f9OF+uXEyysIPsLamAnwLmN+JiIyO4hs743N3HuWLLve/Z33YPPsGGU5Qp3n?=
 =?us-ascii?Q?pqDSaqFsgdXtDJVud2dW9bmHNwq/mPm1UxI84xN+u7kuFa7zyU7gBiM484Se?=
 =?us-ascii?Q?N4I6PPKjxTNh6fo+4lLUfgQqbzQMbZm5X4Hfgh2XOMWwTI2yILC0xyCA/pjS?=
 =?us-ascii?Q?p4Q0O/Mr4PZYiC/bEKPk4plO/FB+IGYJdJvzbkVheRitsIxvaYIb9JUZ8u2H?=
 =?us-ascii?Q?DewWRjAdzL8n28lVjMDwUuAaLAjh2U6BGAPRwNLavNDq1tUFCbBbbadw2+s4?=
 =?us-ascii?Q?1+mv9nA7BVr+lm+qGIYP50n5nY53HsXK597GUmkk0bMtlSGQ+Q80Sg80G//c?=
 =?us-ascii?Q?hkVzaQW1PfyfPnSsKbIDkPKebqYl1KZ1Rn1rFCUqBNQOwq9Vd19Fu/ffudvO?=
 =?us-ascii?Q?3H2+iKJ8aq8kxBNyDlGW9pE2uryFG5jSYFgl9HyztLi5bLN89XvAAwAaI2em?=
 =?us-ascii?Q?bt7kmFILbwpBCd44tAU612FOrhNBCaDQxSy1UKRk1G/IWdiaqGZzugfnkZ63?=
 =?us-ascii?Q?tOOHEB4Ul24SDsbWVRGxgm+MnrGgzilwfQ26UDQxrX+lOfS7sXYAcicbx1tf?=
 =?us-ascii?Q?YYE861yfqbZ3glkB/IaLOJ/CEkwjfAS+dFCntVq8aihDgGkFsbxkRQhrdjv4?=
 =?us-ascii?Q?5gBv/TxmtIMiPRZTH7FpFVriZmjfQKSpKlR/lsDya/oKbJMcqHpyG4lJ1sb2?=
 =?us-ascii?Q?nTN1i/BXIWDcYQyWS7oJO/6kB9eHiaEOwa3zRgzKzvjt0JM89bDmGwGIi6LM?=
 =?us-ascii?Q?SknqL/teGdjLkrqISXzBg9/KKvyKbNPhhPxHAUEqZgB9be3p4sLMwRIZ0Osz?=
 =?us-ascii?Q?rsRDx5+VdknLNgg25uufPL5xmrHnduuXR6HAT/vJpR0j1BqpOA1UuJjzUEPJ?=
 =?us-ascii?Q?hCJUqRmNA6U10zNhFN/E3ciJb1pVBPL/YILjmBor06JEMDNLPg0KY0Sa8Dhy?=
 =?us-ascii?Q?tggBjrF/jIzcbJ5z1k9q2ovL5rzxgrFdLFrQtuQaYjNjwWHi38K3Nr/Up7Z8?=
 =?us-ascii?Q?tFiF5c2e8cfOtjmNGnsp7tG3Ay2blklSAFgSy78rR628KjuuWUtn6mLSYoP1?=
 =?us-ascii?Q?EQqRKMaPgQvYL8Z/JYOigQbPLkRKLttknHtAKapfMxOj73qYTgQekHL9gcTk?=
 =?us-ascii?Q?Yhwow7kyYhMAvii1IviqcbNHb6Gful9QBaG0kpzu81Nb8KvxIWQqow4mNony?=
 =?us-ascii?Q?BQUeTnZ3OgOB5KeoyRlJMA2jJaSFapHUylL9IeAm5hhiGaAyNDdwr3FEQu5s?=
 =?us-ascii?Q?MZNX2LouQgb3csYHhTXNvZzIhce3C69H+VssXL4YoNQ/0TNW7t5hcdCdEdjw?=
 =?us-ascii?Q?T7D6LahVjuym2gRLfqHb8YMkNDavklaZFqZXIyybx9yZAwZW/91DgUhFQYEN?=
 =?us-ascii?Q?I4Y2mWjqY2cSfmuAskYDktyeIZETU9GovQQvghJJb2dBdmjinqRIjXV+kN3d?=
 =?us-ascii?Q?W+ut3gtckw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e5567f6-394b-4dca-2d83-08df56b67db0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:09:50.4331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YZH2lZMzTX0hLQ1jXfb6cyKDvBbafQewrwvww61BOdq70euXinIJr8z4DhwP0RnkQhvLa5UJMMzSJFKYYS+c0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8333
Received-SPF: pass client-ip=40.107.201.43; envelope-from=kevinhuan@nvidia.com;
 helo=CH4PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The emulated CXL mailbox currently ignores aligned 32-bit (DWORD)
writes to the 64-bit Command Register. When a guest tries to stage
Identify with two DWORD writes, the previous command remains staged.
Ringing the doorbell then executes that command.

Patch 1 updates mailbox_reg_write() to handle both Command Register
DWORD offsets via deposit64(), modifying the addressed half while
preserving the other. Patch 2 adds qtest coverage for split-DWORD
Identify dispatch and independent non-zero upper-DWORD staging with
the doorbell clear. The latter catches fixes that handle only the low
DWORD.

Tested with the CXL qtest suite on Linux/AArch64, macOS/arm64, and a
big-endian Linux/s390x build under user-mode emulation.

Kevin Huang (2):
  hw/cxl: Handle DWORD writes to the mailbox Command Register
  tests/qtest/cxl: Cover DWORD mailbox Command Register writes

 hw/cxl/cxl-device-utils.c |  11 +++-
 tests/qtest/cxl-test.c    | 132 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 142 insertions(+), 1 deletion(-)


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
-- 
2.50.1 (Apple Git-155)



Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CA8606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ExYacniE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbcyw-0007nf-Qy; Thu, 10 Dec 2026 07:10:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbcyr-0007lM-RS
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:10:39 -0500
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbcyp-0003JC-Hq
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:10:37 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uhnl7XuZVdVQKT2/m+zOpNUa1zJEM+Pz5SgzMGNU/S4gkOXpaYixR6XQ5F3e0R0XryuYiBUwz1tkIgWT2Ej6Lu/W2Cl444uRn8Eu0CD5W3XMcPzm3UvsT9/xgqeKOycKB1LxXer33OuCGobQx/gD9otrDa6twTIZjBgjHxowLagpdN7L7/IUohk+BH+AaGT5cfos/16M2OxsZ+iHG4mw8OSruqIa/gBbKu9s+I9wfPqIXOhtWojUjR2jkevnihdTBi0mHXk4egp1w9IEqkDyK2yYOsYMPiMfhTVKK6EerQ83lSTRFKhOX0emNn/X2OqYYAirIWMhSxy/ikePfVap+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E25irSqo4ZRpz1/2svsOr2XgIM0OEueg1GJyYvItx/E=;
 b=SgV90z+R+kATKa3b5WBCoWTsSyI9gz08M39Lw7tV+p5sjvNABWZfdSLN4BBQ2zPXFrIeDE1qQoP3kJa2/CcEHdH7Apa9HYEKDY/S8PR2O9shx8U26TuuVAl9SsRTuQaEvfvewIcoyWiQC9OgZMGd+6sNrF8yihgLlAhxlFDpTiioAUS7n2YUmYBdI7sRbDpPi/STKSg2jcw6sMPb/yfd5BCFhGjN7QGybi9QrBkECSOgEaeL3HLfuR8ckLBMaCFTMrYMZlpj07tpr13FBiigWRiblvDMGiHcXqOiSa3Q75n79hgqxdp7YpfirGBbOeI7dBalTsUl2GB4VQBRgbww5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E25irSqo4ZRpz1/2svsOr2XgIM0OEueg1GJyYvItx/E=;
 b=ExYacniE2twLwjCxi30sWqA3wUq7dHmP3ZPCcTk4Ydoy7rwtNnhPyvyeFLjcTvmcL+ybSUA4UgZYbgRIcwcandZ502FemEuDxCqAHNiGNyDmgeDP275fPWTfYRRDqftp1Q9VR0j4cZWs2xJACqu/Ix17mJ2lkRSY6DOUf2tJpJ4yYxjrGMPiK4GuANGSRCmGXJ27vNdeZL9wZafGIK1BIFPsWftKE4LdMMXTROc6kk9nrPRBKWnw4cplIIJ6Mep6RQsGABk2zXkIHZ9o5I8Tp6gj9xb/8w7+VkQhLHjOdUAppRbI4DzuLWfBgiwjt1eTk01Wjri9aaelQn3jJ/X1Fg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by IA1PR12MB8333.namprd12.prod.outlook.com (2603:10b6:208:3fe::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:09:56 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:09:56 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, junjie.cao@linux.dev, anisa.su@samsung.com,
 linux-cxl@vger.kernel.org, farosas@suse.de, lvivier@redhat.com,
 pbonzini@redhat.com
Subject: [PATCH 1/2] hw/cxl: Handle DWORD writes to the mailbox Command
 Register
Date: Thu, 10 Dec 2026 20:09:39 +0800
Message-ID: <20261210120940.89231-2-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210120940.89231-1-kevinhuan@nvidia.com>
References: <20261210120940.89231-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0231.apcprd06.prod.outlook.com
 (2603:1096:4:c8::23) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|IA1PR12MB8333:EE_
X-MS-Office365-Filtering-Correlation-Id: 62bdd57d-9ba0-4ad7-c62f-08df56b6816b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: FimJxbBaesw3+i1VC/6hhgYAYrj+B41btDWkm3sGxRetx96rDIZU25hveUxZdsiFAAjK20yDn24ZCHxpAqF3+dtDBnec863QmmUiIRcNMuYXZxsKJ3IsPhyEyAD6D3jCboHJty/fUlJqFb0u6CoOvgVdhuTssZJMTCkdz+pCe1akfslHqPG+GxBxq2iyDg8cMfCDoMChEAhWiGuhej2HgFfcup5DV/HL8QLuCAP1A0O4KmcSK0uYnZa0mkqFMgHeIctRwtcg1Vepureh7MAwPnkrou+JabciW/md2t4tjlhClc+McqfCPq+8VYkO1HjJMhWySWfprulww4GEsUTDkANWHi0Q8VcA0fi3ya7XKK4IgJAl7MuSrq2xsE6GExcRQhSjfR67cA1RrBR217TWa8Nmj01jgp5vITox/x1YeK6rlmsG2UA9JzB6jMhmq7c+oPEQUUQoeK8ZmaQlXKRzoqp7WVTjHoplS5YX8JLvwiD7aMW0kQ88IJkxcSEZZFACd7h8GpffNiadYzBo0h50UKEkuCb4RNULMQZDCzc53OPuDG3EbG3rjw9gZm1ZkAAo5I62O9Cv3YEzTqGCpIdnGhwLQbIESmnfsbsBMvrG6xV/CeBWjeZStZn8A+uA5hKuNMd2dBQouYDLPyJ0KUxaTZUFBgKiP7ff2iVgH5/lEQg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yZjQnS8RQJ+b1+E1ytrZzZ0jyPZCdmj2a424t++N5KB8T2I2QkLc+QdGToKx?=
 =?us-ascii?Q?eiJTz6wBTWrW6wYPbZo9BawaOZHzXQm3w0QV92sIJ6tLe8NfnYSa3t1lmQVi?=
 =?us-ascii?Q?y+QCsomt8jrklQO9qIl/vbneo0tcr6njieIKHUNDosY4j8bnmzY3D32RWfMm?=
 =?us-ascii?Q?xZQzXc/2zlWj1FrNR9jO2wcfqtX33vKlIOAdP6OLZ3P1ChyqhYBHfq578FEQ?=
 =?us-ascii?Q?sh7pOy8YsEZSx3shDvFD8E3MsGlMqOva92miQfmEuDvi4JuHtKgjoVd60YvQ?=
 =?us-ascii?Q?0vMzIO0g5iohVkL4cMBprniozom8Js1Qm8/33P6mwYQsmDB+cWkj49vpTO9R?=
 =?us-ascii?Q?thQJ1/U1QSDMg9jU5S6X927/+Tr00/oeQ3VHqEK/eBSFDAMO5WwlbMIxs7HG?=
 =?us-ascii?Q?AfwDk4zTSebyMIHTEtLJcdFI7J3OgpDo6WJm9lN51lluUVwrEtUWfdYAA6eT?=
 =?us-ascii?Q?vSl2yKq7WVd0b5yl6VZy2ead2xqKOJ7vKt+I8QWDI9NHLt7e6E7ciO2JU+mM?=
 =?us-ascii?Q?xEozRAQXbhtUJi8td3Oj0okZC7GGMpTIUTpSWFsW7ykzozGC70EHjbskmAoI?=
 =?us-ascii?Q?8l3vVA9CIcMq8CnVaAQc4OWiD4+AXzN/Japl84DgkrTMNOz9Fe82Gslr5nHF?=
 =?us-ascii?Q?D8gxj1CNO8k7tkduHFRigLwD6FqWLF5GQL0xJZBSQvtSMHfZwM+vAfx+D5EM?=
 =?us-ascii?Q?AkgOQNfynqPu1rpQv1SbczzJU/DcAm+2aXHcDfCD0rX0cDclzcuG+J3dLWe6?=
 =?us-ascii?Q?WW+RG81uyRBw87ZHLwoWT7whSFjE7RNwNrFb3DSndPWe8GkJZR1GiEgnOHMe?=
 =?us-ascii?Q?40gkOpfBZZEv1aDS8DVcVSmN9RzVeMEQoTROI/zVgsIaX7193hoBHmXEo1Qx?=
 =?us-ascii?Q?5fEpKHYHAc9t5c7nk829iF+Y+w55UnTbgPpovJXRDY5XndW9INZDwJ7q49bJ?=
 =?us-ascii?Q?AfJRM0E+MR9LpLv/OcUFdAF3BcuOK/7EFk+E98BJtn1jCCGnC2W/pRmgrWfm?=
 =?us-ascii?Q?P3TeZmoLAJDtg5EjDEDHAI17FQkPiKuDnVPqqnw9pcQu1qlbuCfx6qhCOq9u?=
 =?us-ascii?Q?hvOp/xhR1MFlHsgbmoaeug8J8wEwbLJdTM/gsfkG2LzKxxIRjC8ObIt0owaR?=
 =?us-ascii?Q?T4M82tEQ7IEw/e3nR13mRCHs8raXPxkvJmw8FuutAgz+F3671HrnAdzJ8RbT?=
 =?us-ascii?Q?pDiVQqbxmBbTH3pMQIdQ5KqrVsb7yucyaGzR2a+o6gPwpqDrNtrlG9wTc66k?=
 =?us-ascii?Q?f9drWhS+l5gWyvA5L9cVI/hdd4uuHo+yPL+SnCjpbYbPhdLCEaJIqqXErrco?=
 =?us-ascii?Q?3n7k22l7KDB9DTYxVBQ1hMFdXX2+5ydXvFERI9lje95FC40KEyDB3jmTmmiR?=
 =?us-ascii?Q?3oRFj2voRQ12ZsDhurS55afaC4Sy6+kmBk7jzHp6GKqWk5Af6qgfXbMZaxsh?=
 =?us-ascii?Q?McI9BrMJwxc/GO3EOB5V4EBpVjwE+dtAugcol2G2SGZ0g+h8rTFecqHQ1uDH?=
 =?us-ascii?Q?HukS8qFbjbsVwsLlKFEMvXhwL6jSZNKueHvNQ5Dd6sSquAbxJFYNFhX7tzzy?=
 =?us-ascii?Q?Vpv0hmRpATw+QEqbsQ06Z0vg8bXDOvWDSzuAk2TN35JbeA2N5i62rlL5n0VK?=
 =?us-ascii?Q?AHwe1oU/BK/Nl1Tm1rJHaUZZws8uuA5XGBNY6OaP4gXfUWFiLCuMT1+RTWIL?=
 =?us-ascii?Q?JCdvflzOO7l0QhpIbQNzd1M8WBa3XCMHheABUt+lUjayKn+7pl3ggySzj/7D?=
 =?us-ascii?Q?fbYJUDvIog=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62bdd57d-9ba0-4ad7-c62f-08df56b6816b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:09:56.8284 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mr2B78m9tnNpfHaNu6kue76a63lk21XbV0QXkM6YPHJjq1V+2A2NeznqkhKCsDfT8CZ725vnE243tN6W74sAjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8333
Received-SPF: pass client-ip=2a01:111:f403:c111::5;
 envelope-from=kevinhuan@nvidia.com;
 helo=DM1PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per the CXL specification, the 64-bit Command Register accepts aligned
32-bit (DWORD) writes while the doorbell is clear. Currently,
mailbox_mem_writel() ignores writes to both the lower and upper DWORD
offsets, leaving the previous command staged. Consequently, if a guest
stages Get Supported Logs and tries to replace it with Identify Memory
Device via two DWORD writes, ringing the doorbell executes the
previously staged Get Supported Logs command.

Update mailbox_reg_write() to handle both Command Register offsets,
using deposit64() to modify the addressed DWORD while preserving the
other half of the stored command.

Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5145
AI-used-for: code
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-device-utils.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index e150d74..88fbfa7 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -174,7 +174,16 @@ static void mailbox_reg_write(void *opaque, hwaddr offset, uint64_t value,
 
     switch (size) {
     case 4:
-        mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
+        if (offset == A_CXL_DEV_MAILBOX_CMD ||
+            offset == A_CXL_DEV_MAILBOX_CMD + 4) {
+            uint64_t *cmd =
+                &cxl_dstate->mbox_reg_state64[R_CXL_DEV_MAILBOX_CMD];
+
+            *cmd = deposit64(*cmd, (offset - A_CXL_DEV_MAILBOX_CMD) * 8,
+                             32, value);
+        } else {
+            mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
+        }
         break;
     case 8:
         mailbox_mem_writeq(cxl_dstate->mbox_reg_state64, offset, value);
-- 
2.50.1 (Apple Git-155)



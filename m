Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0987606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sd4zYIqR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbcz0-0007pp-QL; Thu, 10 Dec 2026 07:10:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbcyw-0007nW-3t
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:10:42 -0500
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com
 ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbcys-0003JC-4h
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:10:40 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=alqOQWZb2llQ+hq2jG7/P5Etevs9NGw0w+zZDSa6wfv0Qhxfj7cmqXyNlePCrgiTuQf2h9mz9tKtagswLB5StVUb15lHYqApjFDPbDzqxYtiEjAc30FLxR47e/IhIXRbwRlXVIQLEhw/S25W6oAVkhQ5N6wbhd5UjRjj/TnAL42ekuF+0GDWnnwoCjX0GaHBG45lKftrZrAZluMgg6relLmque17UOh11a6n4mY8po2k84Gtre1VWY8sVkAfhibeU9By0mv1VHKE1r+hwi2+FJFlrvRH0paPxmSlm6SYekGzMZkv16pxC0he9K6A5t+wWmlFYM8Ldnq8Xp5yZ4T3/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WdFgfXCdnMMisIfhCGbMkHzlAVk21T41EEx7jGNDajQ=;
 b=S26gMmnBRg1DHoiblWeCyc4jJw+k8ChSWHKm5YonZWJEO/MgR70HN8kCVW9sqjtwt5hhEWbk/GPIFaFHf1dH5W1MP9pw3v0VivWn2koD5SFpaTqDFOaCkALmdCZEsCoZVgMvd30ENYYCwwfjAGc+9MG8anhGbGpOn2QVUGAaBCJ4k4Qz+57IQo+5icYUD0Hnh+875iWws8HKm4RSoTCHraYvqoWmUUcqa3O5BTW4NlPlO4V3n9HDMiB1Dit0DcNNxh0NQvecyWoKfH9wZ6LktRpfroqnL++0mhExGgTSuEMVSURA5hhqNUJi4MxU033oudAzbBDwrqW/bFlu63Rk2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WdFgfXCdnMMisIfhCGbMkHzlAVk21T41EEx7jGNDajQ=;
 b=sd4zYIqR/jkhzp4CJjx3oqfqrhyHjI5Jsn6XYul7sYqRQRG9vJVXwbdmt32HBXxWNGDz7FHiDKDEBGIZA/t7kYvGwrVFZ+dAt5SQPl1MfQI94xWiwb2mqHhRCEMtLvy+p2tg9JagtKWs1uN5D76BeMVexflJBp4bj9WAZDRhEzJSBmAaP/mC4Vb+w8KQSe3f2yke4/bnar5+AlBMeGOT38kVLl/PAnB5os+vF/vB9ckLbpFhgo+F/Oe9mivYne16F1tLsNoYCQucaimEnJmOCyQYrxs21Aa9QXCXQaRCzSZu1KloHcT7d41AFbxCsZ1qMbJstABd7CG8qj0yBzx9pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by IA1PR12MB8333.namprd12.prod.outlook.com (2603:10b6:208:3fe::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:10:03 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:10:03 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, junjie.cao@linux.dev, anisa.su@samsung.com,
 linux-cxl@vger.kernel.org, farosas@suse.de, lvivier@redhat.com,
 pbonzini@redhat.com
Subject: [PATCH 2/2] tests/qtest/cxl: Cover DWORD mailbox Command Register
 writes
Date: Thu, 10 Dec 2026 20:09:40 +0800
Message-ID: <20261210120940.89231-3-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210120940.89231-1-kevinhuan@nvidia.com>
References: <20261210120940.89231-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0241.apcprd06.prod.outlook.com
 (2603:1096:4:c8::16) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|IA1PR12MB8333:EE_
X-MS-Office365-Filtering-Correlation-Id: dc444170-f707-4235-f49d-08df56b6857e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 3K4DIpJWuyabitdlYxFaS+fkeMYqZthtXHxx7OeROyGNrhKrtKHNvjOjGjcNdnx5ImXodxiV9QEycW2ztEcTPE6k8NYEFkG4Mh+BZPDjSmp750Q4mgWDXRJFg7uAGqqTt+qV0hDvfGnbIa8EKaas2C9Wj6eYynZyFhjxvMqpUKxY0b42dozwG9f3jbjpFOV+zdc55wHrNNTn9m/Of22h7qRoeC6afJi7nlqsZr4IDI5mmtg9FtWrdWoYbzrmmkqRR9iPbCN75EXeKmZGNgx+buJt1igf98PIz99G13/zTeNVdZIUyEKZemCdeiERxSLhQhJfqYhF8/j8RraHIyiqR/Tgm/gU+7ZOmFr88MS8iVVllvvjWCepTtLnNEJqkS80ZXFD+tcld1k24cx0Qa+kjdQCSdqqiHiw5ns5VuxXTEh7jhVvoxQgVaO6b3mAPiUNTmi3/2lmX1/NZR6ELaTJ1/sO4c24cGu3IIKqa67tyRWdNNWCZNfuxoWQKBmX7TnFmPajL4fCwFm+UW6SvfyLpG+pAHmpisCWyzwydEk/NVv5ki0DUx5gK8DC5D7SFnwjkl/gMubiQNuuKasQRJDT5gOnlhJeENDZbmjHcjFbWCZBtXR4JRweR4SVLbJeKySYPd/jNHbed9jY3kPikCNAyVATtX7bUnTgAhIYUFQhjKQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Y0wvTUF3MC6xAHO0SMW/rWV4KmlUS1ElyX1yPK+qw8r/hNk3m75i90eBcXij?=
 =?us-ascii?Q?TSYgM+neixwMfYzBREXSjv8HTcX5TxeZfq7mqGPW93cBO/Zb4d6LynbuVYKg?=
 =?us-ascii?Q?V+5UnUL7kXplwLnU/56yBaHeJKhcK0sPjMznmGP2Vctvb75UughuxRevYOGY?=
 =?us-ascii?Q?KUbHXS6OH27G3O+uiusiAJbM2NfAkp8ZNWQWwQ3DritCRNspR25TrS1FGZuK?=
 =?us-ascii?Q?ood5xI8DCx3gN0lUTWCl1IgcIg0j9a2bEhB2zN02xSWclF47gmzhRyjrvbVa?=
 =?us-ascii?Q?UUQG78b1GPzX6KamWbZ4w2hrP2dvCFF8i1LMKIzpgTQ8UZkkkcIgnaDCV1Cr?=
 =?us-ascii?Q?99mSxkA4rzxO/s4HLGznpiSyZtE7VHlcahsCB3jitTta1X5obwL+S+9iEPpg?=
 =?us-ascii?Q?riEYzfaoMP9cFI3kl/K0RPPFhq/zkP8seGpxArfjRe574jeo5nSDx0kVwuiT?=
 =?us-ascii?Q?nSHXmpwjQkb3hjF8tWhXjfaL2P2RcaL48XMnwQGURumhOMTvoFwSYGMK0avY?=
 =?us-ascii?Q?pzBurWD80iCWTo7106BpFsYYhHTK/zWUouMfJuHU8UST8I7019uHXzbXyNfV?=
 =?us-ascii?Q?sdcCBstYnctv+7dseo3sXHtRBGH2UkmCnYENyFZMsOWaRV/K8muEJjbKXlSq?=
 =?us-ascii?Q?qpELl2tOOwQ9JBvBC5EoRvR9N+TJxiD/r1QEPFg51+ybcUEigZPpMzPSxup/?=
 =?us-ascii?Q?B90cGrgptWU8DQsqdSmBkq39z0MZx0Y+P6iHX4siHvc/Cy8qIDiRynXxHCZb?=
 =?us-ascii?Q?onGb1NPomQL3mGfs2uDs6Mv+WjPzfCgaz5Fx1D9x2YETMKhA46o6dDIOkgxR?=
 =?us-ascii?Q?RLJLwC3+KZkeXNT1gLyZ2QnEw/inV8Q3u2LLDSAEHMu5pyuV/PMJjVc8Jaea?=
 =?us-ascii?Q?Wvs4LGPGJbd3LIk0t5tp7ef+eMo5l/foVmvHy8CCCWC9oHCu81b6ZuZ9vfA8?=
 =?us-ascii?Q?qckHGSBbN9v4jOlSyq4iG1RXG+NVi6hEFbIGyVXQ81/rh2FZCSydQYSFetT0?=
 =?us-ascii?Q?0kXqcN/AOQ9oQxPqAq9xyK7SXDpmMDqPv25SFbHaJdzm1yuU5JE3rGHnFj6T?=
 =?us-ascii?Q?ZdDwgzqQ9GE6UYEcYeM5P8f/vmYjd69Lb7DEOPvslLu08KFSOi1IGJrMHdCk?=
 =?us-ascii?Q?hD+1a7tBfHREdgpQyibdJ6EBWnNGLtHYCS5u3GJehHRFSKb+QwbnJcOcUPy/?=
 =?us-ascii?Q?5idSyGLYzJd2mCEki6qrG6O/56hQk7Ou0xW0jDZXo1PSMBagI2z9hjA4C3/1?=
 =?us-ascii?Q?mTPeVP/K0AJCmBMXdHhK0uAimAtnmgIMReT7OqSGTjcSIxfnc3ugrQkuALB2?=
 =?us-ascii?Q?aMeFgpHRfx0UhDFYYYHhOviqex1QfaOdm5Mlnfc9THPiO9Id7B2VLxKhbmc6?=
 =?us-ascii?Q?o9WGc4EWBat01NP1MyU34IkQNVlJwR99ROQnNut8uWIUuf4PVAKf0uQab5GA?=
 =?us-ascii?Q?E+JDRhnS0P9sJZtqsDlHAJd+XCRxHrYRQc+fRmw4Y2sgcothnG9sZRAH1d87?=
 =?us-ascii?Q?JesAYub3kNVjQA1NnzU+G5tWM+ulxFE9lJsjYb62YDx4zN56Sj6Co98qudGR?=
 =?us-ascii?Q?GBbAW3boix56q9oLHWtB865KKpuZvHSvO2nk2IFecThwoNsKczyfBtzg1Gq+?=
 =?us-ascii?Q?0gmHISwe8zQNseskO+IGV68pKxO5gcHde4y2fFts/JSEXOtKdiQZVPRLpXiv?=
 =?us-ascii?Q?bBRoos75XBPPkNy6+XmZfUk6TjMo95Mxw4YNNY0cdIXao1v6x/kXLbwL63YP?=
 =?us-ascii?Q?Qpq6JLo3RA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc444170-f707-4235-f49d-08df56b6857e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:10:03.6941 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gtHFPsSueYCSWetFEQI0RbEkahXklejFQUpa+C0j13l60LJTJbUzoKp2+J1Um6ul9M7GUKUn6g9IwT1hcsjrqw==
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test case that stages Get Supported Logs in the CXL Type-3
mailbox and then overwrites it with Identify Memory Device using two
aligned DWORD writes. Compare the resulting response with the one from
Identify issued with a single QWORD write to catch regressions where
the previously staged command is dispatched.

Since the upper DWORD of the Identify command is zero, also test a
non-zero upper DWORD while the doorbell is clear to verify that writing
to either half of the Command Register preserves the other half.

AI-used-for: tests
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 tests/qtest/cxl-test.c | 132 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 132 insertions(+)

diff --git a/tests/qtest/cxl-test.c b/tests/qtest/cxl-test.c
index 49d820c..0aac32c 100644
--- a/tests/qtest/cxl-test.c
+++ b/tests/qtest/cxl-test.c
@@ -6,7 +6,12 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/bitops.h"
+#include "hw/cxl/cxl_device.h"
+#include "hw/pci/pci_ids.h"
+#include "hw/pci/pci_regs.h"
 #include "libqtest-single.h"
+#include "libqos/pci-pc.h"
 
 #define QEMU_PXB_CMD \
     "-machine q35,cxl=on " \
@@ -88,6 +93,129 @@
     QEMU_RP QEMU_T3D_VMEM \
     "-M cxl-fmw.0.targets.0=cxl.0,cxl-fmw.0.size=4G"
 
+enum {
+    CXL_MBOX_OP_GET_SUPPORTED_LOGS = 0x0400,
+    CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE = 0x4000,
+};
+
+static uint64_t cxl_mailbox_start(void)
+{
+    /* QEMU_CFMW puts the root port at 34:00.0. */
+    const unsigned int root_bus = 52;
+    const unsigned int mem_bus = 53;
+    QTestState *qts = qtest_start(QEMU_CFMW " -nodefaults");
+    QPCIBus *pcibus = qpci_new_pc(qts, NULL);
+    g_autofree QPCIDevice *root_port = NULL;
+    g_autofree QPCIDevice *endpoint = NULL;
+    QPCIBar bar;
+    uint64_t bar_size;
+    uint32_t base, limit, cap, offset;
+    uint16_t command;
+
+    root_port = qpci_device_find(pcibus, QPCI_DEVFN(root_bus << 5, 0));
+    g_assert_nonnull(root_port);
+    g_assert_cmphex(qpci_config_readw(root_port, PCI_CLASS_DEVICE),
+                    ==, PCI_CLASS_BRIDGE_PCI);
+    qpci_config_writel(root_port, PCI_PRIMARY_BUS,
+                       root_bus | (mem_bus << 8) | (mem_bus << 16));
+
+    endpoint = qpci_device_find(pcibus, QPCI_DEVFN(mem_bus << 5, 0));
+    g_assert_nonnull(endpoint);
+    g_assert_cmphex(qpci_config_readw(endpoint, PCI_CLASS_DEVICE),
+                    ==, PCI_CLASS_MEMORY_CXL);
+    qpci_config_writel(endpoint, PCI_BASE_ADDRESS_3, 0);
+    bar = qpci_iomap(endpoint, 2, &bar_size);
+    g_assert_false(bar.is_io);
+
+    base = (bar.addr >> 16) & PCI_MEMORY_RANGE_MASK;
+    limit = ((bar.addr + bar_size - 1) >> 16) & PCI_MEMORY_RANGE_MASK;
+    qpci_config_writel(root_port, PCI_MEMORY_BASE, base | (limit << 16));
+    command = qpci_config_readw(root_port, PCI_COMMAND);
+    qpci_config_writew(root_port, PCI_COMMAND, command | PCI_COMMAND_MEMORY);
+    command = qpci_config_readw(endpoint, PCI_COMMAND);
+    qpci_config_writew(endpoint, PCI_COMMAND, command | PCI_COMMAND_MEMORY);
+
+    cap = readl(bar.addr + A_CXL_DEV_MAILBOX_CAP_HDR0);
+    g_assert_cmphex(FIELD_EX32(cap, CXL_DEV_MAILBOX_CAP_HDR0, CAP_ID), ==, 2);
+    offset = readl(bar.addr + A_CXL_DEV_MAILBOX_CAP_HDR1);
+    g_assert_cmphex(offset, >, 0);
+    qpci_free_pc(pcibus);
+
+    return bar.addr + offset;
+}
+
+static unsigned int cxl_mailbox_submit_identify(uint64_t mailbox)
+{
+    uint64_t control = mailbox + A_CXL_DEV_MAILBOX_CTRL;
+    uint32_t doorbell = R_CXL_DEV_MAILBOX_CTRL_DOORBELL_MASK;
+    uint64_t status, response;
+
+    g_assert_cmphex(readl(control) & doorbell, ==, 0);
+    writel(control, doorbell);
+    g_assert_cmphex(readl(control) & doorbell, ==, 0);
+    status = readq(mailbox + A_CXL_DEV_MAILBOX_STS);
+    g_assert_cmphex(FIELD_EX64(status, CXL_DEV_MAILBOX_STS, ERRNO),
+                    ==, CXL_MBOX_SUCCESS);
+    response = readq(mailbox + A_CXL_DEV_MAILBOX_CMD);
+    g_assert_cmphex(extract64(response, 0, 16),
+                    ==, CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE);
+    return extract64(response, 16, 21);
+}
+
+static void cxl_mailbox_command_dword_dispatch(void)
+{
+    uint64_t mailbox = cxl_mailbox_start();
+    uint64_t command = mailbox + A_CXL_DEV_MAILBOX_CMD;
+    uint64_t payload = mailbox + A_CXL_DEV_CMD_PAYLOAD;
+    uint8_t expected[CXL_MAILBOX_MAX_PAYLOAD_SIZE];
+    unsigned int length, i;
+
+    writeq(command, CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE);
+    length = cxl_mailbox_submit_identify(mailbox);
+    g_assert_cmpuint(length, >, 0);
+    g_assert_cmpuint(length, <=, sizeof(expected));
+    for (i = 0; i < length; i++) {
+        expected[i] = readb(payload + i);
+    }
+
+    /* Stage a different zero-input command before setting Identify. */
+    writeq(command, CXL_MBOX_OP_GET_SUPPORTED_LOGS);
+    g_assert_cmphex(readq(command), ==, CXL_MBOX_OP_GET_SUPPORTED_LOGS);
+    writel(command, CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE);
+    writel(command + 4, 0);
+    g_assert_cmpuint(cxl_mailbox_submit_identify(mailbox), ==, length);
+    for (i = 0; i < length; i++) {
+        g_assert_cmphex(readb(payload + i), ==, expected[i]);
+    }
+
+    qtest_end();
+}
+
+static void cxl_mailbox_command_dword_staging(void)
+{
+    uint64_t mailbox = cxl_mailbox_start();
+    uint64_t command = mailbox + A_CXL_DEV_MAILBOX_CMD;
+    uint64_t control = mailbox + A_CXL_DEV_MAILBOX_CTRL;
+    uint64_t high = UINT64_C(1) << 32;
+    uint32_t doorbell = R_CXL_DEV_MAILBOX_CTRL_DOORBELL_MASK;
+
+    g_assert_cmphex(readl(control) & doorbell, ==, 0);
+    writeq(command, CXL_MBOX_OP_GET_SUPPORTED_LOGS);
+    g_assert_cmphex(readq(command), ==, CXL_MBOX_OP_GET_SUPPORTED_LOGS);
+
+    /* The marker encodes an oversized input length. Never submit it. */
+    writel(command + 4, 1);
+    g_assert_cmphex(readq(command), ==, high | CXL_MBOX_OP_GET_SUPPORTED_LOGS);
+    writel(command, CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE);
+    g_assert_cmphex(readq(command),
+                    ==, high | CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE);
+    writel(command + 4, 0);
+    g_assert_cmphex(readq(command), ==, CXL_MBOX_OP_IDENTIFY_MEMORY_DEVICE);
+    g_assert_cmphex(readl(control) & doorbell, ==, 0);
+
+    qtest_end();
+}
+
 static void cxl_basic_hb(void)
 {
     qtest_start("-machine q35,cxl=on");
@@ -313,6 +441,10 @@ int main(int argc, char **argv)
         qtest_add_func("/pci/cxl/basic_pxb", cxl_basic_pxb);
         qtest_add_func("/pci/cxl/pxb_with_window", cxl_pxb_with_window);
         qtest_add_func("/pci/cxl/pxb_x2_with_window", cxl_2pxb_with_window);
+        qtest_add_func("/pci/cxl/mailbox/command_dword_dispatch",
+                       cxl_mailbox_command_dword_dispatch);
+        qtest_add_func("/pci/cxl/mailbox/command_dword_staging",
+                       cxl_mailbox_command_dword_staging);
         qtest_add_func("/pci/cxl/rp", cxl_root_port);
         qtest_add_func("/pci/cxl/rp_x2", cxl_2root_port);
         qtest_add_func("/pci/cxl/cfmw/default", cxl_cfmw_default);
-- 
2.50.1 (Apple Git-155)



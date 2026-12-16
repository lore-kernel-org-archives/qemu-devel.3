Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C28606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YIQKalmb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpIn-0007hq-91; Wed, 16 Dec 2026 08:44:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdpIj-0007hZ-C1
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:44:14 -0500
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sairaj.K@amd.com>) id 1xdpIg-0006NJ-OW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:44:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pYC3QHO6vHM/RJIF30xsBJ4B8xMypT/mNyRq6BgvI98fXTbZzWGO1bgvMqpf9JAhD3qrgGgCz8H5RSlprgSp5ziWsXOj+BU+DHrudyZxjGqHWA0giFTcMkOgOpbaMozzmIsYRlckFpJmc6Lye2sgP/P2N0+BkHGkscB6/KfXTrJVXw1e2WnKt5jUIFiGwoC3/y8psTT+2cO/INWxcbAgt6cLyswMqeXCMo1mS2gSR1C7ZGIpDTQVH9NURc0WBVjz8BppR8HtZ+1Op7LJlx7VrDxzbeE90U08fkO4zrKNTsoQSDJWKkBqYfoY1VdopmCoa3V9FcK7sGmuufM/glLokw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3ILhCO/89D7UawkCPsYahoyTw+H5STpAe4JACfhrDE=;
 b=ZGEv52p6kup3W52GKUhaFR2Yw5Avmy1+Sk/IipNi+ILzfZ0+cBNEW5V3WasGqspqOx70Fidkdy+jDOfn4WlJFUqflepUg1tlTQ/8AsBQMVZBKT4IvWvHiUyqerlwJWaa2YS9Klb/uzoE6SByKJSuxSNFFUPFBZDkFiuCKgkg+I3NbhMXpHDByNecuTMchEIkw9mWLAnanESDVAP41F5CEzMSz3hYscvgNyKcg5JY6YC+Te+DSHAtSwnrBHlG4wEJeJdfJAKhxRZC2N0qEsJTreLXsDRezbiTkesNe2KUc45//BkJ2d81zjF6u2+9M8S8SOJiLMW33scqU5dt8FRBpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=amazon.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3ILhCO/89D7UawkCPsYahoyTw+H5STpAe4JACfhrDE=;
 b=YIQKalmbqfPBGJnB4M64EQp6iQuhnfXPWI8SvkDlGwYclooa6ZUTckExKyOv4m71OtTZ9pwzPAeDW/BumDsuY72IX+RW4woZYnWVJGoZ9U8IKOncOIFMfsvCQeM8lFNk8PkoYS6XLRyycem0fU31L2WoZiutwgm6l/4JawH9/XQ=
Received: from CY8PR12CA0033.namprd12.prod.outlook.com (2603:10b6:930:49::12)
 by CH8PR12MB9768.namprd12.prod.outlook.com (2603:10b6:610:260::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 13:44:05 +0000
Received: from CY5PEPF00000E82.namprd05.prod.outlook.com
 (2603:10b6:930:49:cafe::96) by CY8PR12CA0033.outlook.office365.com
 (2603:10b6:930:49::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 13:44:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E82.mail.protection.outlook.com (10.167.247.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 13:44:04 +0000
Received: from [192.168.1.47] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 07:43:57 -0600
Message-ID: <bfdaaa9d-d76b-480e-8f10-41edd6228efe@amd.com>
Date: Wed, 16 Dec 2026 19:13:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, <nh-open-source@amazon.com>, Peter Winkler
 <pszucs@amazon.com>, Alejandro Jimenez <alejandro.j.jimenez@oracle.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH] hw/i386/amd_iommu: Trace the device table entry on
 INVALIDATE_DEVTAB_ENTRY
Content-Language: en-US
To: Peter Winkler <pszucs@amazon.de>, <qemu-devel@nongnu.org>
References: <20261215133137.74654-1-pszucs@amazon.de>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <20261215133137.74654-1-pszucs@amazon.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E82:EE_|CH8PR12MB9768:EE_
X-MS-Office365-Filtering-Correlation-Id: 3140dbf9-e200-4189-39de-08df5b7aa690
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|56012099006|11063799006|261009223027099003|13003099007|22082099003|18002099003|261022105027099003|261102123227099003|261022075727099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: +hHQ6o/u1Yz0C6t8uNLTBT3kJrps/coOj5k8TFHIpXZlJ5Siv4YzI1vjUd+DvCL+3L5MCjX6UE60pgHT+N3S10FWeVaRiR1vkp9CHAZ5Ps/GYXJHjnz1s0q6aLXVZgibinne1ASe/dEN8KZSdYPXbOV2/gczm6Fhef5NQQT9sOnEgauSRZzE08MetJE3Ib++MvZWMlexm2Uife82htLhvwyqsq4HQ0+wsKPFLrGqDLeJlQjtyFSTw5/gC9EK1HCwsQqY1/di2roUdWI8groQ6Yvb9OUIhKfbJHU7B8YG7XfIztIYYVD9vqFVDuL4E/HL20jHcoq67rqj+wrhlCqsA1HlIbexuOzHrEomZrd6E4D4z6GFNkDppOqr7TJe8bUhOJYpq8Zs+VHCBZx9FfLlZ40FeE0H29nESIGvaXOoF9tz0GJhiUStHPW2fPXMY8gPQyZ9jdQArTHRAt3Imc6wt/aBJNGRGZPX3+o2AjHFzKJfEfqA4dqLlv9d7+WgCuo6CSt0mep9izUIXLeW15gYL+MT8D/edx+fJO7KlhTM8jgD1dRYGeE6L/YxL+1WB5iCL2jmPRiLxWPnVpxIsrlgCQYb6psf/C5K88e2o1KUZFaXr8ci0JTquUbMsQmcwUKXsOe6ktdkEqQ0MkSQokSPKrzoRv23h1nIYigcYcwC+r5LhqO/5z9R/weGoyEwyJ+gLZPPRF4BFalBVhYWvYMTBw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pNomvO4xgCNsUnIOC3Y1PwanVj0PuYIIFQh4tNuD4Bdz+CXRB2DOf2g5BZfyj3nvM8Ua3guNmBMU2jYOhC9QuMVXg1wJixCG/E0P4FXwIQvKOJkXOBlzry0gcmi+YcNMs4Frmb7C138BihkT3XGAca61ub/0OsJxYURCJYfdf2j/anpyLuRSOcJnfCJfJl9+aahbi/8enF5Dov1qHLVFVT/aHWms8qhrvY+wbiTyLdJn5FCarmAU7sUWNx1mNeF7j61+Ig/+UnT5AW0e/WzIV3GJCyTY9pW2J1kqLUOevtX3kZnZGojkA3g0GUiMvISDZdagV5TfctGoIi+k86jphoWq01nme2ZOqfsnLQfoyLj1c0qpemev313l0yb8kbG5LNtuQGCk9aFmwjXdKqOA3qNBijQhjVf1NH+N9T8EKo0spJN53CTrFXp6+K2REkyL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:44:04.7611 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3140dbf9-e200-4189-39de-08df5b7aa690
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E82.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9768
Received-SPF: pass client-ip=2a01:111:f403:c110::1;
 envelope-from=Sairaj.K@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 7:01 PM, Peter Winkler wrote:
> [You don't often get email from pszucs@amazon.de. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> From: Peter Winkler <pszucs@amazon.com>
> 
> The amdvi_devtab_inval trace event names the device whose entry the
> guest invalidated, but not what the entry now says. This makes it hard
> to see which domain and page table the guest kernel moves a device to,
> or whether the device is left without translation in between.
> 
> Add amdvi_devtab_inval_dte, which logs the V and TV bits, domain ID,
> paging mode and page table root of the entry. The entry is only read
> while the event is enabled. It is read directly rather than through
> amdvi_get_dte(). That function writes an event to the guest event log
> and may raise an interrupt when the entry cannot be read or is invalid,
> and enabling a trace event must not change what the guest sees.
> 
> AI-used-for: code
> Signed-off-by: Peter Winkler <pszucs@amazon.com>
> ---
>  hw/i386/amd_iommu.c  | 21 +++++++++++++++++++++
>  hw/i386/trace-events |  1 +
>  2 files changed, 22 insertions(+)
> 
> diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> index be4b9b28ef..6448ea5d78 100644
> --- a/hw/i386/amd_iommu.c
> +++ b/hw/i386/amd_iommu.c
> @@ -1311,6 +1311,27 @@ static void amdvi_inval_devtab_entry(AMDVIState *s, uint64_t *cmd)
>      if (s->dma_remap) {
>          amdvi_update_addr_translation_mode(s, devid);
>      }
> +
> +    if (trace_event_get_state_backends(TRACE_AMDVI_DEVTAB_INVAL_DTE)) {
> +        uint64_t dte[AMDVI_DEVTAB_ENTRY_SIZE / sizeof(uint64_t)];
> +        uint32_t offset = devid * AMDVI_DEVTAB_ENTRY_SIZE;
> +        uint64_t dte0, dte1;
> +
> +        if (dma_memory_read(&address_space_memory, s->devtab + offset, dte,
> +                            sizeof(dte), MEMTXATTRS_UNSPECIFIED)) {
> +            trace_amdvi_dte_get_fail(s->devtab, offset);
> +            return;
> +        }
> +        dte0 = le64_to_cpu(dte[0]);
> +        dte1 = le64_to_cpu(dte[1]);
> +        trace_amdvi_devtab_inval_dte(PCI_BUS_NUM(devid), PCI_SLOT(devid),
> +                                     PCI_FUNC(devid),
> +                                     dte0 & AMDVI_DEV_VALID,
> +                                     dte0 & AMDVI_DEV_TRANSLATION_VALID,
> +                                     dte1 & AMDVI_DEV_DOMID_ID_MASK,
> +                                     get_pte_translation_mode(dte0),
> +                                     dte0 & AMDVI_DEV_PT_ROOT_MASK);
> +    }
>  }
> 


Hi Peter,

Thanks for the patch. Seeing which domain and page table a device moves
to on an invalidation is useful when debugging guest kernels.

I'd rather not add another DTE read here. amdvi_inval_devtab_entry()
already ends up reading the DTE through
amdvi_update_addr_translation_mode() →
amdvi_as_update_addr_translation_mode() → amdvi_as_to_dte(). A second
read in the trace path means two reads that can disagree if the guest
changes the entry in between.

You're right that calling amdvi_get_dte() isn't an option as it stands.
It can log an event and raise an interrupt, and enabling a trace point
must not change what the guest sees.

amdvi_iommu_replay has the same problem. It's called from
amdvi_as_update_addr_translation_mode(), which has already read the DTE
through amdvi_as_to_dte(). The replay path then reads it again and can
report the same fault to the guest a second time. I also need the silent
DTE read for the upcoming cleanup which calls amdvi_as_to_dte() in
post_load function of the migration (As qemu should not change guest
visible things during migration).

To fix it, I'm planning to add a way to suppress event-log reporting for
these internal lookups. I'm considering either a parameter on
amdvi_as_to_dte() or a flag in AMDVIAddressSpace. With that in place,
your trace event can reuse the already-fetched DTE, and the helper stays
silent towards the guest. I'll work out which of the two is cleaner and
send the patches soon.


Thanks
Sairaj


>  static void amdvi_complete_ppr(AMDVIState *s, uint64_t *cmd)
> diff --git a/hw/i386/trace-events b/hw/i386/trace-events
> index 3337a7e19c..55b253b4fd 100644
> --- a/hw/i386/trace-events
> +++ b/hw/i386/trace-events
> @@ -97,6 +97,7 @@ amdvi_pages_inval(uint16_t domid) "AMD-Vi pages for domain 0x%"PRIx16 " invalida
>  amdvi_all_inval(void) "Invalidation of all AMD-Vi cache requested "
>  amdvi_ppr_exec(void) "Execution of PPR queue requested "
>  amdvi_devtab_inval(uint8_t bus, uint8_t slot, uint8_t func) "device table entry for devid: %02x:%02x.%x invalidated"
> +amdvi_devtab_inval_dte(uint8_t bus, uint8_t slot, uint8_t func, bool v, bool tv, uint16_t domid, uint8_t mode, uint64_t root) "devid: %02x:%02x.%x V %d TV %d domid 0x%"PRIx16" mode %u root 0x%"PRIx64
>  amdvi_completion_wait(uint64_t addr, uint64_t data) "completion wait requested with store address 0x%"PRIx64" and store data 0x%"PRIx64
>  amdvi_control_status(uint64_t val) "MMIO_STATUS state 0x%"PRIx64
>  amdvi_iotlb_reset(void) "IOTLB exceed size limit - reset "
> --
> 2.47.3
> 



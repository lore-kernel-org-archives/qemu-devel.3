Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B06E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP83YpeB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKUh-0005hQ-On; Thu, 17 Dec 2026 18:02:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeKUg-0005gP-JI
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:02:38 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeKUe-0007Se-Fm
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:02:38 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b931543721so818364a91.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548555; x=1798153355; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5ubSM+ipSELhe/YpdS7A2FEQhRQu6N6jenesx3uVpuk=;
 b=fP83YpeB7wGlkSNp1CarM8Hx1sMx8hruFFBGfwLPc3xe95MHHx0ThdWAod0rsJC5Nv
 ClQSpXDQX07Jh5GgxgRIOjR1zmUNIMkvxYe0o+Hil6sT4YbRDYZpV8gQ0eEBc6RNqfAf
 Zw6WZ1fq7fyOr6ATEm4qH3pdAzwHJBQKMoeU8uwaR2oi65MBxFZ8yEV3+Z1H1tLSzbau
 Xg2+e0ANo300jqywr4ZiI+ci3+CjU6N0ve7l6FU/s8en6TJlW/orgNO+Ypky58BCr8Kp
 L1ZowujM9E5zIyfqi7K7iJPO7Uc8Fy4AeVt/pqOyZNX+AlG4BtshECHclLRvFp0qZrWR
 rypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548555; x=1798153355;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5ubSM+ipSELhe/YpdS7A2FEQhRQu6N6jenesx3uVpuk=;
 b=uLtEMs505KCFgCODTNFjHSkrO9Q2oS2FJSycfq3ngOBay4SZ8Z6AgvYTXmDQQIRded
 cofRm4Lm6fikAQRL6KipBwtcWIcKli1T1PqWvjBPzlRw52YeCEbyNtAU/XtQXmmg/VcS
 BgctPmOGnpGeNCwzDJolG1zTuNHIu3Zr45k6uYiZ/o9f9kwoExdoNt1pS0afppFc197W
 cxU10cXMnegvr2xqopwtPuBjhJEujzU16jWkB8dcL2UCRigYA7024lzhGg5ER7ObcDlu
 z6lUNG8iR6OJMerDqHe29Flui7sqmdqFjP/juPgoi2ypFkrFqrULCshy8Eyp5wwI/QIK
 8bBA==
X-Gm-Message-State: AB4q+uHLWF71sXgwMHSvUGtrF1nkzsjF1KnnZBc5ONscb9/xaB9PBAbo
 7YdNuWDF2JPW1na+JcF0AVqeKy4b/NpWkve6KS77dEMdvRiPFd2fl5SB
X-Gm-Gg: AZFdTZejnLXwMCktTZUD3ZT07DEc1Lt1Hhhqrdy9jnJWwioqNNaH60NKSJuQRlydrvP
 tmm5cSI6ZZvNNTIp22CWvg2ceQiulqFc1wj3bT/ORWkpnN5BmWcG0X0lLdrenaplVdX/33I3fs6
 5YGj5D4m2gGEyP7gfk9NpPYjR8UmvEHtOEJk0Hp0Yoz6D97GfYTDnJhAFQBdkc70bXtJUZjUJxR
 Be5Y/04nB4qdQQzKP/uxSZaGwV2S86FsbdzUwPMwvIqafkAHGJwYw7yjdVgQF98APQrNJCfu03v
 GS4XczleklnuVB8TgNBQA/o49OPknjgfjePYQH4aN+WABBheB+XKxBPmHeEO4ygjLNxi6X/T9C/
 QW7gPpCHWWVV8j0U2f2P1Z4OYAjjcf7H6RLf5Jgbcn1xPcMGO6g0C+loHJE4TBkgq7+YyKVFdb7
 Q2Sgdrml+7Y9Kxt2VrW32D6j6bnJPwHEdlkSVdMuAgChcouW7Wtp7zXlCi2VhB55sonH/cLrYys
 9NLf1es5tI2zUPhRmMIzsEDSKXurKL6P1LmElM38vnVoJJm2ydANwGs99wCtdXne7j+5mRl9jzL
 3iODSpaEMuaDdIvFQ7DADlzdsE0e8xmLW63o+P5xLE/p1djZpeXQ2FU3qhIJe8apo2YKwUpkqPR
 CpJ9d
X-Received: by 2002:a17:90b:3987:b0:3b5:a3:442c with SMTP id
 98e67ed59e1d1-3b98f6b6b0amr167228a91.48.1797548554811; 
 Thu, 17 Dec 2026 15:02:34 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db284b3sm342501a91.2.2026.12.17.15.02.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:02:34 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 08:05:38 +0900
To: Mirae Lim <lovemirae94@gmail.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, linux-cxl@vger.kernel.org,
 junjie.cao@linux.dev
Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Message-ID: <ayRqwlgNaIpQZ-dX@cxlqual>
References: <20261201115128.597068-1-lovemirae94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201115128.597068-1-lovemirae94@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=anisa.su887@gmail.com; helo=mail-pj1-x1032.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:51:28PM +0900, Mirae Lim wrote:
> The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
> 8.1.3) keep the values written by the previous guest across a system
> reset or Secondary Bus Reset.
> 
> Linux writes only Mem_Enable in the DVSEC Control register.  On the
> first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
> Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux takes
> the device to be already configured through the DVSEC Range registers
> and checks that those ranges fall inside a CFMWS.  Range Base is 0,
> which is outside every CFMWS, and the endpoint fails to probe:
> 
>   cxl_pci 0000:0d:00.0: Range register decodes outside platform defined CXL ranges.
>   cxl_mem mem0: endpoint2 failed probe
> 
> Restore Control to its initial value in ct3d_reset_hold(), which
> clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
> are also guest-writable (cxl_component_create_dvsec() gives them a
> write mask), so reset them to 0 along with it.  The DVSEC location
> comes from the range recorded when the DVSEC was created
> (cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
> CXLDVSECDevice, so nothing depends on the current config space layout.
> Only these fields are written; the DVSEC header and the capability
> chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
> 2024 patch for this problem did, rewrites the extended capability next
> pointer and drops the CDAT DOE capability that follows it.
> 
> The initial Control value is shared with build_dvsecs() through
> CXL_DEVICE_DVSEC_CTRL_RESET.
> 
> Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
> Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
> early return.
> 
> Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
Hi Mirae,

This patch looks good to me. I was able to reproduce the failure and
confirm this patch fixes it with this patch applied on current master
(e2374801a) and kernel = v7.4-rc7 with topo=single cxl-type3 under
pxb-cxl/cxl-rp and tracing enabled for pci_cfg_write via:
	-trace enable=pci_cfg_write,file=$OUT/trace.log

Without the patch, the kernel sets the control register to 0x6 only on
the first boot, which seen in trace.log. The following appears once in the file,
across multiple reboots:

pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6

Where 0x100 is the start of CXL Device DVSEC, so with the control
register offset of 0Ch, the control register is at 0x10c.

With the patch applied, the endpoint2 probe succeeds on reboot because the
kernel sees the Mem_Enable is clear and sets it, so the
trace file has "pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6" multiple
times.

Tested-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>

> ---
> 
> Notes:
>     Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CXL tree
>     because it broke the CDAT DOE:
>       v1: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
>       v2: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
>       dropped from tree: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
>     
>     Testing:
>     - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without this
>       patch.
>     - With this patch, 3 guest reboots and a system_reset all pass.
>     - Checked the five reset fields directly with setpci.
>     - Also checked with sn= set, where the CXL Device DVSEC is at 0x10c.
>     - Setting Secondary Bus Reset in the root port's Bridge Control
>       register restores the five fields as well.
>     - cxl-test passes.
>     
>     Not covered:
>     - Root port, USP and DSP DVSECs are not handled.
>     - RWL behaviour (fields becoming read-only once Lock is set) is not
>       implemented.
> 
>  hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
>  1 file changed, 29 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> index 1ff01121f8..82a7a72d6e 100644
> --- a/hw/mem/cxl_type3.c
> +++ b/hw/mem/cxl_type3.c
> @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
>   */
>  #define UI64_NULL ~(0ULL)
>  
> +/*
> + * Initial value of the CXL Device DVSEC Control register (CXL r3.1 Section
> + * 8.1.3.2), used both when the DVSEC is built and when it is reset.
> + * Only IO_Enable is set.
> + */
> +#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
> +
>  static void build_dvsecs(CXLType3Dev *ct3d)
>  {
>      CXLComponentState *cxl_cstate = &ct3d->cxl_cstate;
> @@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
>  
>      dvsec = (uint8_t *)&(CXLDVSECDevice){
>          .cap = 0x1e,
> -        .ctrl = 0x2,
> +        .ctrl = CXL_DEVICE_DVSEC_CTRL_RESET,
>          .status2 = 0x2,
>          .range1_size_hi = range1_size_hi,
>          .range1_size_lo = range1_size_lo,
> @@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
>      CXLType3Class *cvc = CXL_TYPE3_GET_CLASS(obj);
>      uint32_t *reg_state = ct3d->cxl_cstate.crb.cache_mem_registers;
>      uint32_t *write_msk = ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
> +    uint8_t *dvsec;
>  
>      if (cvc->parent_phases.hold) {
>          cvc->parent_phases.hold(obj, type);
> @@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
>          return;
>      }
>  
> +    /*
> +     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r3.1
> +     * Section 8.1.3) to their initial values, so that a guest booting after
> +     * the reset does not find the Control, Lock and Range Base values left
> +     * by the previous one.  Lock is RWO and must only be cleared by a
> +     * Conventional Reset, hence this placement after the wakeup check.
> +     * The header, Capability, Status and Range Size fields are read-only
> +     * or device-defined and are left as they are.
> +     */
> +    dvsec = PCI_DEVICE(obj)->config +
> +            range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
> +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
> +                 CXL_DEVICE_DVSEC_CTRL_RESET);
> +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
> +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0);
> +
>      cxl_discard_all_event_records(&ct3d->cxl_dstate);
>      for (int i = 0; i < CXL_EVENT_TYPE_MAX; i++) {
>          ct3d->cxl_dstate.event_logs[i].irq_enabled = false;
> 
> base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
> -- 
> 2.34.1
> 


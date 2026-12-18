Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3D7606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzFCKWzh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xecJN-0007Ax-8M; Fri, 18 Dec 2026 13:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xecJM-0007Ap-Fz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:04:08 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xecHb-0006xR-6w
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:04:08 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so1586094b3a.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 10:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797616916; x=1798221716; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E1gY6/h8pwgbxp9EG58ig5/7C6opIYPnAKk3L1CxxIw=;
 b=WzFCKWzhYJNVq53z+lmDEhkRa8TA+wD8f0uHAS2HP0njRHZtiZB2FzH4exO0wSxbP0
 pKIGPZLn4vPhTHXUNoc756qEa2dEMeg9vXl+mElUcB3YFcULzQV81AbUlZ3xvqfa7dLP
 yLn7EwQoTpuYRgDv2wH3LDwcyvxgCsldta5ZsiwYXmf5rJVOLU1dUwrFg3cuRgibUVh2
 ZUtA8h201ZEO9s1WrqzpgW888WgJ5lMoAoSyZzQTY0MffhIpRGbCc22PLwVRadkTpYan
 7eWKSTZQB1ergVTW2YhLdgipXjQ5S6tb3Udp7L+LUG0DvqquD5SxBxNmDM38NP9cw4Ix
 YCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616916; x=1798221716;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E1gY6/h8pwgbxp9EG58ig5/7C6opIYPnAKk3L1CxxIw=;
 b=EOxSOQI6T6xj76Gv+j884k45jMpVQ5mmNWmVh0yd6Jp7RsqSP9iZ69tg7ojLkSHl10
 I5lF6Pejd22FMNDsTnfr+3d/Gm8QgDFcFN8dtq4NnZcGJq+mAMpA0fKNPG2SciN3fnbt
 7CYE/sKAEUZGAyg+cLxwLYUK2k2moUjnEJ/a+sVaZjuNt8ADXvvVIxvtop0mPGNZLW8a
 42AYNe0ABzRa2us55MaaRbR0GkLCt8Bq+lLWeoEZuPhLWCdC9vpJamRxgxCA9y0+S4on
 n/aOI4QhSvYXpQtepApBjG2/fVlGoTncYRE0BjxX8To4Cv2TuRtw77NZGY1vmQuMRoou
 eXHQ==
X-Gm-Message-State: AB4q+uEr85JBMUbojGGeNvOb500VqS0fH50DXAnTdl6IVzJ2pPVGzBCZ
 YRsYRcsREciDZP4ejpXRZrmpy4kVPCkWwwZGFDVaV6X1FJJ1FVP0pDG9
X-Gm-Gg: AZFdTZeZpZFwOfX/dZ0JRIuHNbcrDMJ7wkcJALTup2UonnbetDtc6Erd5wwFMjNWf27
 +hwjb5RJ6L7B6nhsdDfLgI8EHcpKQCe9g8imRsUDCQ0o+JMs8TG3rqTvpFu4tMHl3f7R/DeuMhY
 n96X6cLrdgqDnUIcSO4XrbAZp3KOTJ96NJ6xVHVtSqQeFyvtTd6WwRVQiL1OzUx9EXEPHaFGhD3
 TMSZwHLS0w/XNWgIxve4AhH335vHOaJnK5oBTAGTj4Xf6GEjHostppirlzIJktnxXSKwLeRQdn6
 vf36PJyANQcvDZTcND065XuQRSXGMfCfpqLjp9kRIwGdvgaeXpm2yL7ggMFDHqagMwKnuheHu7P
 rZUEwXwqSRxy6ZAV+keWCJ2p27w+L2DXUQegHBQRyKVYbrbmUKKpdWy2hUZsMIOCGwgWG1oNt77
 rbWkAzOENtNYbihKr6o0H9zxvvUHoS75h8vklb24cHDyxDHEzBfrIpu3xNvsgylUaHEhOXLuy/K
 +Q+svNGiUT0RqrMzaW0kDMJovtqHFryfXaT7mxtbDRhfBhL88KDpTqTIwueyYqenGzPTV/IpOn6
 Nxlb74I8IDJccS/7i3mXdNtp0GVVyM3yduGeHC1aUdTLw4yg8aNwi55VNaEwhCtfxLoPJB+lGZN
 MLQ0bJg==
X-Received: by 2002:a17:90b:4fd0:b0:3b9:48ed:e89e with SMTP id
 98e67ed59e1d1-3b970259f56mr5024817a91.43.1797616915650; 
 Fri, 18 Dec 2026 10:01:55 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm11366881b3a.14.2026.12.18.10.01.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:01:55 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 03:04:58 +0900
To: Mirae Lim <lovemirae94@gmail.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, linux-cxl@vger.kernel.org,
 junjie.cao@linux.dev
Subject: Re: [PATCH v2] hw/cxl: reset the CXL Device DVSEC on Conventional
 Reset
Message-ID: <ayV1yuzgHYE3dR9J@cxlqual>
References: <20261218102433.262208-1-lovemirae94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218102433.262208-1-lovemirae94@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=anisa.su887@gmail.com; helo=mail-pf1-x429.google.com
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

On Fri, Dec 18, 2026 at 07:24:33PM +0900, Mirae Lim wrote:
> The guest-writable fields of the CXL Device DVSEC (CXL r4.0 Section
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
> Lock is RWO (CXL r4.0 Table 8-1) and is cleared upon a Conventional
> Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
> early return.
> 
> Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
My tested-by and signoff from v1 can still be applied since no code
change.

Tested-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
> 
> Notes:
>     v2:
>     - Cite CXL r4.0 instead of r3.1 in the commit message and code
>       comments.
>     - Rebase onto master fed0d8d56b.  No code changes.
>     
>     v1: https://lore.kernel.org/qemu-devel/20261201115128.597068-1-lovemirae94@gmail.com/
>     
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
> index 1ff01121f8..eebab91e73 100644
> --- a/hw/mem/cxl_type3.c
> +++ b/hw/mem/cxl_type3.c
> @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
>   */
>  #define UI64_NULL ~(0ULL)
>  
> +/*
> + * Initial value of the CXL Device DVSEC Control register (CXL r4.0 Section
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
> +     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r4.0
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
> base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
> -- 
> 2.34.1
> 


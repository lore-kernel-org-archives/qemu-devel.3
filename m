Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61989606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcRWVL7J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUQN-0001uI-B2; Tue, 01 Dec 2026 15:26:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYUQ0-0001qV-IN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:25:44 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xYUPx-0003sZ-F2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:25:40 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-386d1859e1cso6141342eec.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156735; x=1796761535; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:date
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9A0Klk7t2EuSAK4UGe2wb4L5Nlj5s/3QVBdM7Mdgyvk=;
 b=dcRWVL7JapZykIMu7ZOZOQq+n2rxQySOz36t2fOx3HlQRnxXH/Bw9mbqp0UsnrW476
 vXUrDRIGyiHaUIIC8yvb4cXvaYhl+X45Nqv+MumH4Pr5JxIocTHKGplU2ZEobILyQ/wL
 3C+w0j5mUv+PXsZh+FXrsKQMGCq32poF7PDf5iHHrDZYoIzDh0T1mSWilChJ9Yo5BWoD
 GJMmTEJQ5ah15tXItE2BSna0gFbD0k0aAo4ayQyDGEozz5A+Ihgc1fCexA/AED1dgLbW
 EyFruInH16XhjTeI+1mxH4dLLr1E6Sj0j0UfqWdmiRcw44mZZDj/b72uBQmJ+r6rTPI8
 xUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156735; x=1796761535;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:date
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9A0Klk7t2EuSAK4UGe2wb4L5Nlj5s/3QVBdM7Mdgyvk=;
 b=IyPUPGmZIeMcxUkmlIk/eCRq4GBMqWU02gOC1LC0Lb3eHGr1WfgZrL0DYkrNsCfFtK
 sdFSPuLeS/N+bjyP+Ulx3ZQ8liy/4i+4htyREC2HbhfN2bHCgp5RxHA1b3EgyLwjsKV5
 3iEOnZ7BbMuUvYYsvKKuWtRqYcTooJfoR52HagHO9rPhVYNAZSI1JPHpWQC+jHnPfW/n
 CTSV4nVLSioFiTcH2nbyV9Oe5tfbtVL5fDadsYouaDey490oPOSBO1s3hyo2MGd/MAoH
 zYEMNPTPcFSI2kLfY81gd1GD0R/HveHvbtIaq9xsp4laxJRvrIx4JDyfffh7/6ev+NR2
 bmXA==
X-Gm-Message-State: APuU4Z+++MIaDpd+0kNnulHzvw8c89ei8Q5Fzgax5ZEib1QwLPgrQyeg
 TnC3DiXKIW98Xx2xb40fa/JLNz0WyKsOVmxge1yueQPeO51pSG/ZQUn9
X-Gm-Gg: AZFdTZdLF+Oy9sQNeCHkR//0l2jWqfjqCE2CkFJhfZ/c5l+wHa4MT0BtCumi8HTMV7s
 MCfLuSwq8qeSEIeNs7Pu6UPN44FH9gJiL5Mi8znQyv2h74lgVCvAKsBXbC/NB5Wqbh7b7zjPwZT
 v5+ljqx5vIVUl5NluVEVRTbvU/0YMGwoptduTulB+c83v0WoC14p3jx6nGo8U14NUP759n7egk+
 WvuHwWEOJiixM8NXwM31DvRim8BaYrxWWqt9uOMdYvKz8Z+x64z0rfmLtTlwgsg/EEV9jhg/8ga
 KjnCbLFnxblT0cp3cAm77HbFubWVyOJr2G2ZKvtIwk0LiwyaQQ9awyZzhWeETe/hAg5WD4Ta5A5
 cAUgJA4TLLeWJ1pocRxGE0yTy88bfizDN7vmNUNyoEusUOJ8EgfUbH2GzcB6lEWGesv5jdOaIpf
 VlVNLyB+pN/8EmPnDckbfUP6XIaUcJMKvsO+gqD1chVZfD8Y6ktTeaVlJc4w0Dr5GCWA5tXFm1K
 VA51fmw192DJD4RIkk0Cd02rU8EttmDKLgTDi798/oH4kgZ3Rc66y6h5kilfMO/y8qDD5EQxR6p
 D+XOS8AQquienjC5Y0zY6OOZJA==
X-Received: by 2002:a05:693c:20ce:20b0:381:761b:f335 with SMTP id
 5a478bee46e88-3856f94eda0mr37163144eec.6.1796156734813; 
 Tue, 01 Dec 2026 12:25:34 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386d605c894sm52530712eec.2.2026.12.01.12.25.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:25:34 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Wed, 2 Dec 2026 05:27:31 +0900
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Jonathan Cameron <jic23@kernel.org>,
 Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org
Subject: Re: [PATCH] hw/cxl/switch-mailbox-cci: Convert to Resettable interface
Message-ID: <aw8tswjByQrWO_CC@cxlqual>
References: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x1333.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 07:54:24AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.
> 
Wrap commit message at 80 please.

And one nit below. Otherwise:
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/cxl/switch-mailbox-cci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
> index 5ba587b..9f99c23 100644
> --- a/hw/cxl/switch-mailbox-cci.c
> +++ b/hw/cxl/switch-mailbox-cci.c
> @@ -19,9 +19,9 @@
>  
>  #define CXL_SWCCI_MSIX_MBOX 3
>  
> -static void cswmbcci_reset(DeviceState *dev)
> +static void cswmbcci_reset_hold(Object *obj, ResetType type)
>  {
> -    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
> +    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
>      cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
>  }
>  
> @@ -76,6 +76,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
>  {
>      DeviceClass *dc = DEVICE_CLASS(oc);
>      PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
> +    ResettableClass *rc = RESETTABLE_CLASS(oc);
>  
>      pc->realize = cswbcci_realize;
>      pc->exit = cswmbcci_exit;
> @@ -90,7 +91,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
>      pc->device_id = 0xa123;
>      pc->revision = 0;
>      dc->desc = "CXL Switch Mailbox CCI";
> -    device_class_set_legacy_reset(dc, cswmbcci_reset);
> +    rc->phases.hold = cswmbcci_reset_hold;

I don't see anything wrong with setting phases.hold directly but in Junjie's commit
(ce8cae) which replaces the deprecated legacy_reset in cxl_type3.c, he calls:
    resettable_class_set_parent_phases(rc, NULL, ct3d_reset_hold, NULL,
                                       &cvc->parent_phases);

which is consistent with what's done for cxl_rp. From his commit
message: "The
    parent hold phase is chained for correctness: TYPE_PCI_DEVICE installs
    no hold phase today, so parent_phases.hold is currently NULL and the
    chained call is a no-op, but capturing and invoking it is the correct
    forward-compatible pattern and mirrors cxl_rp_reset_hold()."

So for consistency within hw/cxl, maybe refer to ce8cae.

Thanks,
Anisa
>      device_class_set_props(dc, cxl_switch_cci_props);
>  }
>  
> 
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261129-cxl-resettable-c40b4642695e
> 
> Best regards,
> --  
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> 


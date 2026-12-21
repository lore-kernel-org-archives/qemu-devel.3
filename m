Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B17606A685
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AhzXZvPA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkE-0002sS-Js; Mon, 21 Dec 2026 06:39:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkD-0002sA-C9
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkB-00075F-JE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853194;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Y/gZ8YY96fQ3m8INEyxl4MaUTUrBmOwWYmjacxsg1dg=;
 b=AhzXZvPACZDl0+PTrRTu4g/PkMn5ajpTmCiSRJFJrseEvujP3ueCYfeLnzwkg4HSGujK8S
 xCBRRzDcSEc8AoErA/8TYNjLo+1XabQv2R6xVKVbLJBByd0CzIlCcEohW7SAbznm+z1amh
 w73WloPuBxCiqcnoXOXYYJv6z93RjUE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-211-3-5-u5y-P-Gry3LPW_7B9Q-1; Mon,
 21 Dec 2026 11:39:52 +0000
X-MC-Unique: 3-5-u5y-P-Gry3LPW_7B9Q-1
X-Mimecast-MFC-AGG-ID: 3-5-u5y-P-Gry3LPW_7B9Q_1797853192
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 14AFF180049D
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:52 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6058930002D3; Mon, 21 Dec 2026 11:39:51 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 12/27] hw: add 'secure' marker to built-in devices for
 ppc machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-13-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-13-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315046.2414377.1041659774846312250.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=7457;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=l7wI9pwha/J5OlUOmuX02u4VTUjKQTWky5QrnBmydYo=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iHKHiwOV/+76cP3kMcybbdBq4Z/PplliJs
 vvid7nEYJSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5craD/wMuvsPSM2RHiMIes7x/RIgIkmmQ4yXyHJWaPhzDS12M+JmZbasHFQnmBn4ckFE5TfLayw
 Jx64BiKG0ESQ3m3uWN78lchsXry90oqF5NKtU4TvKCOZ1U8PaqQYJ14QwWnIAUJHnrkudFUioJ7
 vfBNZi8yxCqRdQjxuMmnYKoBi3G7hJhaHQs2nZ/vFm1eIu8vo2AdZ4s/QM7JEzlFor2jbBWgJhN
 xYLEV/LfpIv44x5E3XL4F0lTIafs0xrwb/uDBJNhI8/bpgUCcWRbI+bM8ZmEDI987AScXgJHC5r
 /NjpiIX+fi3+GWVq/McGIm/6Ya7zdLXInVQmPiEAFXDCTskY64lKkll1gpUIujbbs5ZjaDcbXJb
 9aWTs3YrgiKahk3dJXWHdkedayiKD5GyQ0QShqcteT3E1ZkxWYDg8Sp4hpN+c0cjbE3CcinfUNe
 P7mFNS870md/dKhIx6+iXpxRYDTh2L5LBC+DAoF2AQ1w9xhEgVWaBUAZy7LW3AAQJ28XrbcaPkP
 FPW3gaC7IjJy9PNiWUY56KxorpzvhBOto4N3Nh/vunFf8IPSPAGj9yZOS94dCKAIlKREzIm5t/m
 nHt+MdDaMv6QcE4jmyERyHcaGZadBo/BPjNZPzxI+4twigdglKxUuRo/zwK8ztBdknt6I0VCkGq
 9iSOJS600bAuLGw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Mark the devices built-in to the various secure ppc machine
> types as secure.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> Message-ID: <20261218111704.1516266-13-berrange@redhat.com>
> ---
>  hw/cpu/core.c           | 1 +
>  hw/intc/spapr_xive.c    | 1 +
>  hw/intc/xics.c          | 2 ++
>  hw/intc/xics_spapr.c    | 1 +
>  hw/intc/xive.c          | 4 ++++
>  hw/nvram/spapr_nvram.c  | 1 +
>  hw/ppc/spapr_cpu_core.c | 2 ++
>  hw/ppc/spapr_drc.c      | 6 ++++++
>  hw/ppc/spapr_iommu.c    | 1 +
>  hw/ppc/spapr_rtc.c      | 1 +
>  hw/ppc/spapr_vio.c      | 1 +
>  11 files changed, 21 insertions(+)
>
> diff --git a/hw/cpu/core.c b/hw/cpu/core.c
> index 5fae05ae373a..9dfac4752bc8 100644
> --- a/hw/cpu/core.c
> +++ b/hw/cpu/core.c
> @@ -95,6 +95,7 @@ static const TypeInfo cpu_core_type_info = {
>      .name = TYPE_CPU_CORE,
>      .parent = TYPE_DEVICE,
>      .abstract = true,
> +    .secure = true,
>      .class_init = cpu_core_class_init,
>      .instance_size = sizeof(CPUCore),
>      .instance_init = cpu_core_instance_init,
> diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
> index c30dace4e25e..220e40a84b78 100644
> --- a/hw/intc/spapr_xive.c
> +++ b/hw/intc/spapr_xive.c
> @@ -856,6 +856,7 @@ static const TypeInfo spapr_xive_info = {
>      .instance_size = sizeof(SpaprXive),
>      .class_init = spapr_xive_class_init,
>      .class_size = sizeof(SpaprXiveClass),
> +    .secure = true,
>      .interfaces = (const InterfaceInfo[]) {
>          { TYPE_SPAPR_INTC },
>          { }
> diff --git a/hw/intc/xics.c b/hw/intc/xics.c
> index e32984e9fcfd..3a7a3b30975e 100644
> --- a/hw/intc/xics.c
> +++ b/hw/intc/xics.c
> @@ -380,6 +380,7 @@ static const TypeInfo icp_info = {
>      .instance_size = sizeof(ICPState),
>      .class_init = icp_class_init,
>      .class_size = sizeof(ICPStateClass),
> +    .secure = true,
>  };
>  
>  Object *icp_create(Object *cpu, const char *type, XICSFabric *xi, Error **errp)
> @@ -714,6 +715,7 @@ static const TypeInfo ics_info = {
>      .instance_init = ics_instance_init,
>      .class_init = ics_class_init,
>      .class_size = sizeof(ICSStateClass),
> +    .secure = true,
>  };
>  
>  static const TypeInfo xics_fabric_info = {
> diff --git a/hw/intc/xics_spapr.c b/hw/intc/xics_spapr.c
> index 7663596a4a47..d0afb1406564 100644
> --- a/hw/intc/xics_spapr.c
> +++ b/hw/intc/xics_spapr.c
> @@ -461,6 +461,7 @@ static const TypeInfo ics_spapr_info = {
>      .name = TYPE_ICS_SPAPR,
>      .parent = TYPE_ICS,
>      .class_init = ics_spapr_class_init,
> +    .secure = true,
>      .interfaces = (const InterfaceInfo[]) {
>          { TYPE_SPAPR_INTC },
>          { }
> diff --git a/hw/intc/xive.c b/hw/intc/xive.c
> index 712498d4af41..69d1918bfdf7 100644
> --- a/hw/intc/xive.c
> +++ b/hw/intc/xive.c
> @@ -1126,6 +1126,7 @@ static const TypeInfo xive_tctx_info = {
>      .parent        = TYPE_DEVICE,
>      .instance_size = sizeof(XiveTCTX),
>      .class_init    = xive_tctx_class_init,
> +    .secure        = true,
>  };
>  
>  Object *xive_tctx_create(Object *cpu, XivePresenter *xptr, Error **errp)
> @@ -1611,6 +1612,7 @@ static const TypeInfo xive_source_info = {
>      .parent        = TYPE_DEVICE,
>      .instance_size = sizeof(XiveSource),
>      .class_init    = xive_source_class_init,
> +    .secure        = true,
>  };
>  
>  /*
> @@ -2269,6 +2271,7 @@ static const TypeInfo xive_router_info = {
>      .name          = TYPE_XIVE_ROUTER,
>      .parent        = TYPE_SYS_BUS_DEVICE,
>      .abstract      = true,
> +    .secure        = true,
>      .instance_size = sizeof(XiveRouter),
>      .class_size    = sizeof(XiveRouterClass),
>      .class_init    = xive_router_class_init,
> @@ -2437,6 +2440,7 @@ static const TypeInfo xive_end_source_info = {
>      .parent        = TYPE_DEVICE,
>      .instance_size = sizeof(XiveENDSource),
>      .class_init    = xive_end_source_class_init,
> +    .secure        = true,
>  };
>  
>  /*
> diff --git a/hw/nvram/spapr_nvram.c b/hw/nvram/spapr_nvram.c
> index 0b85412e3e88..9259871b6524 100644
> --- a/hw/nvram/spapr_nvram.c
> +++ b/hw/nvram/spapr_nvram.c
> @@ -281,6 +281,7 @@ static const TypeInfo spapr_nvram_type_info = {
>      .parent        = TYPE_VIO_SPAPR_DEVICE,
>      .instance_size = sizeof(SpaprNvram),
>      .class_init    = spapr_nvram_class_init,
> +    .secure        = true,
>  };
>  
>  static void spapr_nvram_register_types(void)
> diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
> index 9a9351991c95..3a9cf3c15bf5 100644
> --- a/hw/ppc/spapr_cpu_core.c
> +++ b/hw/ppc/spapr_cpu_core.c
> @@ -391,6 +391,7 @@ static void spapr_cpu_core_class_init(ObjectClass *oc, const void *data)
>          .class_data = POWERPC_CPU_TYPE_NAME(cpu_model), \
>          .class_init = spapr_cpu_core_class_init,        \
>          .name = SPAPR_CPU_CORE_TYPE_NAME(cpu_model),    \
> +        .secure = true, \
>      }
>  
>  static const TypeInfo spapr_cpu_core_type_infos[] = {
> @@ -398,6 +399,7 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
>          .name = TYPE_SPAPR_CPU_CORE,
>          .parent = TYPE_CPU_CORE,
>          .abstract = true,
> +        .secure = true,
>          .instance_size = sizeof(SpaprCpuCore),
>          .class_size = sizeof(SpaprCpuCoreClass),
>      },
> diff --git a/hw/ppc/spapr_drc.c b/hw/ppc/spapr_drc.c
> index 7663f232e058..27b29d766c0d 100644
> --- a/hw/ppc/spapr_drc.c
> +++ b/hw/ppc/spapr_drc.c
> @@ -756,6 +756,7 @@ static const TypeInfo spapr_dr_connector_info = {
>      .class_size    = sizeof(SpaprDrcClass),
>      .class_init    = spapr_dr_connector_class_init,
>      .abstract      = true,
> +    .secure        = true,
>  };
>  
>  static const TypeInfo spapr_drc_physical_info = {
> @@ -764,6 +765,7 @@ static const TypeInfo spapr_drc_physical_info = {
>      .instance_size = sizeof(SpaprDrcPhysical),
>      .class_init    = spapr_drc_physical_class_init,
>      .abstract      = true,
> +    .secure        = true,
>  };
>  
>  static const TypeInfo spapr_drc_logical_info = {
> @@ -771,18 +773,21 @@ static const TypeInfo spapr_drc_logical_info = {
>      .parent        = TYPE_SPAPR_DR_CONNECTOR,
>      .class_init    = spapr_drc_logical_class_init,
>      .abstract      = true,
> +    .secure        = true,
>  };
>  
>  static const TypeInfo spapr_drc_cpu_info = {
>      .name          = TYPE_SPAPR_DRC_CPU,
>      .parent        = TYPE_SPAPR_DRC_LOGICAL,
>      .class_init    = spapr_drc_cpu_class_init,
> +    .secure        = true,
>  };
>  
>  static const TypeInfo spapr_drc_pci_info = {
>      .name          = TYPE_SPAPR_DRC_PCI,
>      .parent        = TYPE_SPAPR_DRC_PHYSICAL,
>      .class_init    = spapr_drc_pci_class_init,
> +    .secure        = true,
>  };
>  
>  static const TypeInfo spapr_drc_lmb_info = {
> @@ -796,6 +801,7 @@ static const TypeInfo spapr_drc_phb_info = {
>      .parent        = TYPE_SPAPR_DRC_LOGICAL,
>      .instance_size = sizeof(SpaprDrc),
>      .class_init    = spapr_drc_phb_class_init,
> +    .secure        = true,
>  };
>  
>  static const TypeInfo spapr_drc_pmem_info = {

spapr_drc_lmb_info && spapr_drc_pmem_info might be missing

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>



Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCC6606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLtEibEp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvFV-0002Tn-RK; Wed, 02 Dec 2026 20:04:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYvFQ-0002TX-Ax
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:04:33 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>) id 1xYvFN-0004o0-28
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:04:30 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3209060AB4;
 Thu,  3 Dec 2026 01:04:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C541F00893;
 Thu,  3 Dec 2026 01:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796259867;
 bh=1kkfQ7Z7prSn7G+zmFFW7mkaZGOuVkXX51LnpkfYoM8=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=HLtEibEp6cAa93QQWPgfYb+DEXQF6N40TN7iPYBs3UZqlEhoX1NmvXFduQcO2ez4Q
 QNIoQVIsGkHjJ32jmf+1qkVr6xN5LWu6MvcZOYGR93XFz+V7CNCujTr/O5jpIWNnA5
 wGp0iOjP8kg4O6lVS+gs99bhFDVz3JWX6MuvXKuCdWNIkN34f3BEV0Cgouh2olX0uW
 n96bHP2msUiAuTehLuHyCSHn5RwvUdjmdabpvs9So81mJdCOXHE0QLAnaj2Je/1rST
 Del6IfoG1uuF+rqKT1KPVU5SJVoBQBOz0wtXUrQVD9vwUh+uxEeg0KEUOtdXoJMeJC
 IaHePKWjbHg9g==
Date: Thu, 3 Dec 2026 01:04:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Junjie Cao <junjie.cao@linux.dev>, Anisa Su
 <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, Bin Meng
 <bmeng.cn@gmail.com>, mst@redhat.com
Subject: Re: [PATCH v2] hw/cxl/switch-mailbox-cci: Convert to Resettable
 interface
Message-ID: <20261203010421.1db2d313@jic23-hlaptop>
In-Reply-To: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
References: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=172.105.4.254; envelope-from=jic23@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 01:17:55 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface, chaining the hold phase to the
> parent class for consistency with other CXL devices.
>=20
> Reviewed-by: Anisa Su <anisa.su@samsung.com>
> Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
Anisa an Bin already have this well covered, but FWIW seems inline with sim=
ilar
changes like this.
Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Added Michael Tsirkin who may want to pick this up directly given I've
been terrible at sending curated sets of patches recently :(

I'm also fine with this going via another tree if that is simpler
though I guess next cycle now anyway?

> ---
> Changes in v2:
> - Wrap commit message at 80 columns (Anisa Su).
> - Chain parent_phases.hold via resettable_class_set_parent_phases() for
>   consistency with commit ce8cae (Anisa Su).
> - Link to v1: https://lore.kernel.org/qemu-devel/20261129-cxl-resettable-=
v1-1-590dac4d72fa@gmail.com
>=20
> To: qemu-devel@nongnu.org
> Cc: Jonathan Cameron <jic23@kernel.org>
> Cc: Junjie Cao <junjie.cao@linux.dev>
> Cc: Anisa Su <anisa.su@samsung.com>
> Cc: linux-cxl@vger.kernel.org
> ---
>  hw/cxl/switch-mailbox-cci.c | 15 ++++++++++++---
>  include/hw/cxl/cxl_device.h |  5 +++++
>  2 files changed, 17 insertions(+), 3 deletions(-)
>=20
> diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
> index 5ba587b..157f6f6 100644
> --- a/hw/cxl/switch-mailbox-cci.c
> +++ b/hw/cxl/switch-mailbox-cci.c
> @@ -19,9 +19,14 @@
> =20
>  #define CXL_SWCCI_MSIX_MBOX 3
> =20
> -static void cswmbcci_reset(DeviceState *dev)
> +static void cswmbcci_reset_hold(Object *obj, ResetType type)
>  {
> -    CSWMBCCIDev *cswmb =3D CXL_SWITCH_MAILBOX_CCI(dev);
> +    CSWMBCCIDev *cswmb =3D CXL_SWITCH_MAILBOX_CCI(obj);
> +    CSWMBCCIClass *ccc =3D CXL_SWITCH_MAILBOX_CCI_GET_CLASS(obj);
> +
> +    if (ccc->parent_phases.hold) {
> +        ccc->parent_phases.hold(obj, type);
> +    }
>      cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
>  }
> =20
> @@ -76,6 +81,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const =
void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(oc);
>      PCIDeviceClass *pc =3D PCI_DEVICE_CLASS(oc);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(oc);
> +    CSWMBCCIClass *ccc =3D CXL_SWITCH_MAILBOX_CCI_CLASS(oc);
> =20
>      pc->realize =3D cswbcci_realize;
>      pc->exit =3D cswmbcci_exit;
> @@ -90,7 +97,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const =
void *data)
>      pc->device_id =3D 0xa123;
>      pc->revision =3D 0;
>      dc->desc =3D "CXL Switch Mailbox CCI";
> -    device_class_set_legacy_reset(dc, cswmbcci_reset);
> +    resettable_class_set_parent_phases(rc, NULL, cswmbcci_reset_hold, NU=
LL,
> +                                       &ccc->parent_phases);
>      device_class_set_props(dc, cxl_switch_cci_props);
>  }
> =20
> @@ -98,6 +106,7 @@ static const TypeInfo cswmbcci_info =3D {
>      .name =3D TYPE_CXL_SWITCH_MAILBOX_CCI,
>      .parent =3D TYPE_PCI_DEVICE,
>      .class_init =3D cswmbcci_class_init,
> +    .class_size =3D sizeof(CSWMBCCIClass),
>      .instance_size =3D sizeof(CSWMBCCIDev),
>      .interfaces =3D (const InterfaceInfo[]) {
>          { INTERFACE_PCIE_DEVICE },
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index 608d051..35a2712 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -827,6 +827,11 @@ struct CSWMBCCIDev {
>      CXLCCI *cci;
>  };
> =20
> +struct CSWMBCCIClass {
> +    PCIDeviceClass parent_class;
> +    ResettablePhases parent_phases;
> +};
> +
>  #define TYPE_CXL_SWITCH_MAILBOX_CCI "cxl-switch-mailbox-cci"
>  OBJECT_DECLARE_TYPE(CSWMBCCIDev, CSWMBCCIClass, CXL_SWITCH_MAILBOX_CCI)
> =20
>=20
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261129-cxl-resettable-c40b4642695e
>=20
> Best regards,
> -- =20
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>=20
>=20



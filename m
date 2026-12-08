Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDBA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=FPEhDMMv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xarbJ-0008Ay-5a; Tue, 08 Dec 2026 04:35:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xarbH-0008An-C0
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:35:07 -0500
Received: from smtpx.feld.cvut.cz ([147.32.210.153] helo=smtpx.fel.cvut.cz)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xarbF-0005jx-4w
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:35:07 -0500
Received: from localhost (unknown [192.168.200.27])
 by smtpx.fel.cvut.cz (Postfix) with ESMTP id 9E2D0D755;
 Tue, 08 Dec 2026 10:35:02 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id BBVnT9qIwJX2; Tue,  8 Dec 2026 10:35:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
 s=felmail; t=1796722288;
 bh=qgem+d5J4nDjXHCrdDICyGc2VvDO337GOgHrWm/oy90=;
 h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
 b=FPEhDMMvKYP5GWQMw68qdU8A6RRydeBJReBCg7DGSWdasDqsakqlKvtBlj+D77K8B
 Ac20ic9Oj4qum0mYvhyqnpVdSNDWRqpwd5igkL2f6zFJPgQ9V48dzv3Wkages8QmSZ
 khUXNfAVq5Wsa9DCc+kQduk3SjvLYA5J8/dsAGQruWFShBj4uqVkOd1SgOAiHuEqnW
 DpMM9HrStJ/4x7fEcsiBYI2lxWq2ztnAqV1m0FUY0H9Wk+Hko9aAH1BUgt3tyitpH4
 GghaFngfnw/G8xwn1T7j20sAi4cIlXBjKZlEz2SQEjkaDS3dnpxawpHxzJl8FIpg5p
 E5FsX/4XWGi0A==
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz
 [84.242.78.234])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pisa)
 by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 94AE4D92E;
 Tue, 08 Dec 2026 10:31:28 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: Oscar Alejandro =?utf-8?q?S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: Re: [PATCH 4/5] hw/net/can/ctucan_pci: Convert to Resettable interface
Date: Tue, 8 Dec 2026 10:31:28 +0100
User-Agent: KMail/1.9.10
Cc: qemu-devel@nongnu.org, Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 "Philippe =?utf-8?q?Mathieu-Daud=C3=A9?=" <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
References: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
 <20261202-can-resettable-v1-4-dbfd4515c57f@gmail.com>
In-Reply-To: <20261202-can-resettable-v1-4-dbfd4515c57f@gmail.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <202612081031.28257.pisa@fel.cvut.cz>
Received-SPF: pass client-ip=147.32.210.153; envelope-from=pisa@fel.cvut.cz;
 helo=smtpx.fel.cvut.cz
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, NICE_REPLY_A=-1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Oscar,

thanks for the contribution and I am confirming plea
to Philippe or Peter to push change into mainline

On Wednesday 02 of December 2026 21:06:38 Oscar Alejandro S=C3=A1nchez Luce=
ro=20
wrote:
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> ctucan_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

Tested-by: Pavel Pisa <pisa@fel.cvut.cz>

I am not expert for the QEMU core changes
and plans but the building PCI_DEVICE_CLASS above
RESETTABLE_CLASS seems logical to me and if
it is agreed on by core developers you have
my

Acked-by: Pavel Pisa <pisa@fel.cvut.cz>

Best wishes,

Pavel

> ---
>  hw/net/can/ctucan_pci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/net/can/ctucan_pci.c b/hw/net/can/ctucan_pci.c
> index 4065477..0363827 100644
> --- a/hw/net/can/ctucan_pci.c
> +++ b/hw/net/can/ctucan_pci.c
> @@ -77,9 +77,9 @@ struct CtuCanPCIState {
>      CanBusState     *canbus[CTUCAN_PCI_CORE_COUNT];
>  };
>
> -static void ctucan_pci_reset(DeviceState *dev)
> +static void ctucan_pci_reset_hold(Object *obj, ResetType type)
>  {
> -    CtuCanPCIState *d =3D CTUCAN_PCI_DEV(dev);
> +    CtuCanPCIState *d =3D CTUCAN_PCI_DEV(obj);
>      int i;
>
>      for (i =3D 0 ; i < CTUCAN_PCI_CORE_COUNT; i++) {
> @@ -240,6 +240,7 @@ static void ctucan_pci_instance_init(Object *obj)
>  static void ctucan_pci_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
>
>      k->realize =3D ctucan_pci_realize;
> @@ -253,7 +254,7 @@ static void ctucan_pci_class_init(ObjectClass *klass,
> const void *data) dc->desc =3D "CTU CAN PCI";
>      dc->vmsd =3D &vmstate_ctucan_pci;
>      set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> -    device_class_set_legacy_reset(dc, ctucan_pci_reset);
> +    rc->phases.hold =3D ctucan_pci_reset_hold;
>  }
>
>  static const TypeInfo ctucan_pci_info =3D {


=2D-=20
                Pavel Pisa
    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    social:     https://social.kernel.org/ppisa
    projects:   https://www.openhub.net/accounts/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home


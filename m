Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACF3606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm2 header.b=Ef/hY/uF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=VDCAHKkQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzGf-0006V0-Fm; Mon, 30 Nov 2026 06:09:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xXzGU-0006TH-Jv
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:09:47 -0500
Received: from fhigh-a2-smtp.messagingengine.com ([103.168.172.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xXzGS-0006hY-Em
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:09:46 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 8BC02140240D
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:09:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 06:09:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-type:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm2; t=1796036979; x=
 1796123379; bh=hKhSlTbKDVbbxidRqVGAXAGw+45wY2PH7T8KiKgbVZ4=; b=E
 f/hY/uFYsvpoNZkWtJar6sldNC+WkSOHKqaDcbtoIDKzpP2t7oewZKynlTQop4Wz
 AFyt9f8IySlMXV/F4Iexs+8OJrtF7C1htjrC2oysq2q8kgAMT5vNfMivdbZgo3UF
 o7vSup/233UxayzZm6Z2LTR3yCehumYDgLAL4n1zXrsJFE2nH8RQWuWDgzHF+c4x
 8tNFii2sVyZ1aWqS9zVjprNPtA5Wr/10eUQyG6ltAQKME8iDLdGfiWyVP1s/Mg8n
 zbo1MtHgnEXsqOCiMsj6aPI7EN/qn6kc+oPOp+EHt66cV+FAKc1U04RLz6osY8TD
 L5KcwTg5PbtFWuWqJkxyw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
 1796036979; x=1796123379; bh=hKhSlTbKDVbbxidRqVGAXAGw+45wY2PH7T8
 KiKgbVZ4=; b=VDCAHKkQVDq1QaR1uT2AktX8G3Cv0QjwWSTN9qYhCGiDVrEyx5E
 VzwaHNcFpKsbiBV/QAn6OL9bCI5+U/8t892bJktDuWGonH4vScpEjEmssAXFE/E7
 q+Fjfce0Q2naQjz6t7bJZNc3YRygd6nomT6/gfJJLEnPNUL9QJZqHIY9mmiJpJVP
 ffZbRvw0VYj/xZ3bUao69n+j2hoejrPctnh4SiwXlLXU44XNXWT0Y/cGuiq1kQYa
 /jV+Hd/Kj+jLw67bDwiA1BqMrd9ddLUhDQT3IjxcQen0BN4JWWxzRUzluYGTGjPp
 LG948Y14K+QKqrPXBRb5LyhqUK4PHU0xemw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796036979; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm2:rsa-sha256:ocxdaOYNw7HqUeUUkvZE3fAKKleKJTQ+cWWGD77h3ftSH+q
 L20zfWxXxwNuoJCb5SnZ7AGX5bG7xjsz+DrwxOAQyAsw430pz90TC85QZA58zLXI
 IJ45c6WPqSH9Z+ecGHDQv/HwwVFDhth8yB5zu1CqGXF7xwQloL8gcM+ZN3qU6dQM
 DnUXjYxb/De1mJcSfHFEE/SA+F2eEqq1Ik3Yx95VobsqEVDVcWq6oL38LK+Mv/Zl
 xV+Lh1W0FHV1CsYV79s9l5faMcsZTtvRVxtY85a+z6YsiNQ/mkLY+5wnyM9yIysd
 y6gnXc/Mp6MmKVALoc+t800xVoQb5mD1zAeEaYQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-disposition,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:17PF7jL4m0Kdje8j99bcpsRTMGKd02fr2efzZLOoyUE=:riRUPNsA2wpoE75ONm57SCt1oCfi0FiGJcLOrGMPFr4=;
X-ME-Sender: <xms:clkNa6Sr6bUOSHPtEfhlDBV98m4f733uYoyrUbOlk0P0-CpmJx83aw>
 <xme:clkNa4vG39vPwGBJAz8G-6J25w1xOa62lXOZp-ybgiXJBUTgx5SC4XHwkunmg-p8W
 2jJFCZCcBpFj87mLi0GeVA5OAOJR3ysnbM9Y1dz1g44Qu2BZyzpwe0F>
X-ME-Received: <xmr:clkNazazBZP39yxURWHG-s07E-03xZL8UIYVQiZT0Y1LAxYZhTrhxgSomV7W_g>
X-ME-Proxy-Cause: dmFkZTGnHRJspiNjRbbjqnKk8N0SlnnV/p3MgrVOnYvDFAK5FQ5XGz/A9DIUGZ1p0rM2LA
 VP0975fFL84LGzgpsVc84nKzL1UB0GoNYZ0VRl77r4TF4y/VW3gNcs6tNiq0oopF0W65Pm
 gocwkROk/pWWKQ+aJBOWvjDgPyUkBszQhgaO//1I1GtUm6qv8wBaSrmieeFiMc1q0j9Mx4
 fCWtn48cbRtDQOlNXUxTz6L56y7vBVm7ALO7WgENDn/47iL0HWV+mCGjigfChcEK4s+bhF
 AfaSuN51LUXViUicLnir4H8E/y9IMVY34HT3PB0RaUb3LStvyhWU1rzehubqojEwbUQrG2
 xJUTh3ICiKwbl54FbRlUOq/mv+j9UKOwOy89TS4nVOROhd6HlOiZgmuPaMIXnPDLGqrLDi
 FwU/ofFVVV7EXATESYRcR/krNb9MSTAeIwCLJGbjAT10mfl2soCfsHkVOg/BcOWOI5QwLv
 vl9n3H/3xwlO9p6mIEPKvWYbopW2gLWiV/QhF0+eRaTCaXDdPjVO/uFuhQ5yf2cbQLnKF+
 p9Gsa3TByaJbBBOetsoc11aXGEQRh+48BUi8zwX0UY19gAWee2lHWaiCV7NHOr69OkKYpQ
 l6/Mq2XuwgiO9yHz6UZORivxJ305vgz7gxaBm6vnKZUwxcD/Cq8wuMs0SaHQ
X-ME-Proxy: <xmx:clkNa2ETqbnV3YU2ae3SY1RErvyWRo5qAh5k7FXt2zrxjMn10HqiZQ>
 <xmx:clkNa_zAlTipTXY1tdca9f6zJ-bUnp_c4rIG5-6zNu1IYvn9dP-UGA>
 <xmx:clkNawkDY_c7yGrZWLQXzvJA9_x0lMW0F5O9rZe5ng2iuB2SDs26nw>
 <xmx:clkNawkwpEqTfEltENiJI8nGoc2gHWgQ6geKppHPGMv7cEQvgFWEWA>
 <xmx:c1kNa-qHxPNNIHbY-XGO9YiT-NQkedewRE39T6lwjpfB84RyQuzM37ev>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 06:09:38 -0500 (EST)
Date: Mon, 30 Nov 2026 12:09:37 +0100
From: Klaus Jensen <its@irrelevant.dk>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>,
 Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org
Subject: Re: [PATCH] hw/nvme/ctrl: Convert to Resettable interface
Message-ID: <aw1ZbjdQGTyanm9i@AALNPWKJENSEN.aal.scsc.local>
References: <20261129-nvme-resettable-v1-1-55f35dad862d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="KX88jU5fVy2+3aqt"
Content-Disposition: inline
In-Reply-To: <20261129-nvme-resettable-v1-1-55f35dad862d@gmail.com>
Received-SPF: pass client-ip=103.168.172.153; envelope-from=its@irrelevant.dk;
 helo=fhigh-a2-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--KX88jU5fVy2+3aqt
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 29 08:15, Oscar Alejandro S=C3=A1nchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_PCI_D=
EVICE does not implement a parent reset method.
>=20
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/nvme/ctrl.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
> index 5755aad..4892b1f 100644
> --- a/hw/nvme/ctrl.c
> +++ b/hw/nvme/ctrl.c
> @@ -9903,10 +9903,9 @@ static void nvme_set_smart_warning(Object *obj, Vi=
sitor *v, const char *name,
>      }
>  }
> =20
> -static void nvme_pci_reset(DeviceState *qdev)
> +static void nvme_pci_reset_hold(Object *obj, ResetType type)
>  {
> -    PCIDevice *pci_dev =3D PCI_DEVICE(qdev);
> -    NvmeCtrl *n =3D NVME(pci_dev);
> +    NvmeCtrl *n =3D NVME(obj);
> =20
>      trace_pci_nvme_pci_reset();
>      nvme_ctrl_reset(n, NVME_RESET_FUNCTION);
> @@ -10630,6 +10629,7 @@ static void nvme_class_init(ObjectClass *oc, cons=
t void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(oc);
>      PCIDeviceClass *pc =3D PCI_DEVICE_CLASS(oc);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(oc);
> =20
>      pc->realize =3D nvme_realize;
>      pc->config_write =3D nvme_pci_write_config;
> @@ -10642,7 +10642,7 @@ static void nvme_class_init(ObjectClass *oc, cons=
t void *data)
>      dc->desc =3D "Non-Volatile Memory Express";
>      device_class_set_props(dc, nvme_props);
>      dc->vmsd =3D &nvme_vmstate;
> -    device_class_set_legacy_reset(dc, nvme_pci_reset);
> +    rc->phases.hold =3D nvme_pci_reset_hold;
>  }
> =20
>  static void nvme_instance_init(Object *obj)
>=20
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261129-nvme-resettable-8161585665ee
>=20
> Best regards,
> -- =20
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>=20
>=20

12.0 material; LGTM. Thanks!

Reviewed-by: Klaus Jensen <k.jensen@samsung.com>

--KX88jU5fVy2+3aqt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEUigzqnXi3OaiR2bATeGvMW1PDekFAmsNWW4ACgkQTeGvMW1P
DekFpgf+KV+ZdLtimtuDyj/iz4XhCQkA55IFNt5B+1F1/KOhAXdV68vUW/L21iVk
1nuY7BSuTuTZX7mVi0AdhAEgsddPNyfC+LnWThnfnM188TYPxKg5rN/phmyX1VKG
eYovXhLP9wyx6ciCEy9rXfQMPjKbf6YJZ6/aaU38Vdxllr12N/G7k6SiSjy9/6nO
7wOAYrSdt+UK+U/WEuAt1jwLR0SsZEjH/83xnEdiLrAf4wuTlpHKqpfcIlf09XD/
zyTW4LRxO2y6+ARFpZpVM4U7m4QZogHp5wCYlGUfOq6+/0yReCWgCi1O6fZaWIQ8
DNHmqWbeBbWmdZU+VMl7ltXEwfaTew==
=WF7N
-----END PGP SIGNATURE-----

--KX88jU5fVy2+3aqt--


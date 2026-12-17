Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24457606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=E1GI7UDD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AjdIdfQ7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9cv-0003P0-Dc; Thu, 17 Dec 2026 06:26:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xe9ct-0003Nw-8i
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:26:23 -0500
Received: from fhigh-b3-smtp.messagingengine.com ([202.12.124.154])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xe9cr-00007E-2L
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:26:22 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 849147A0123
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:26:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 06:26:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-type:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1797506777; x=
 1797593177; bh=y1FdM4zsESwGUcDDSqiDtL+xHBfpjnD7LR/Ia6aXt0s=; b=E
 1GI7UDDvZ6Mla6KVOd8wb7AUlOJk55mBpJ3Yryf7T9Q1iTO+F8R8vTl+bzcQstjo
 YhB4Hg++iblJaqF2bBVY360714cKAUq3jkm8zd3jtSAlfcZlszWEt0oKVB8RYQbN
 xuU6Q/0UsV0FnCUDiDHYWqOHHwa6/2/U0q+z3ZINrUv0KR2sgC4nruOqSB9JYnoZ
 ROdozzM7N1qOUrXj7Ryqo2f62A8XMrU3HeDlpBMGbe+GNECN8sV1cICWu7NIuTNR
 5Pv7hxK7pYYI6w9I46oKlAEjRIg+WDSek1KlNSADsYPIR6JQ4DTmmF0sS6JTwFgb
 PGbESdKUj8RHLgmKdeepg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1797506777; x=1797593177; bh=y1FdM4zsESwGUcDDSqiDtL+xHBfpjnD7LR/
 Ia6aXt0s=; b=AjdIdfQ7t912bKb2Gd+G4/et8OXQtYUMD4rMov0V0XyMPn+KhQI
 OM8Y6DJ6b7E4GAIiZUZTqq5QcECT1/tUkxLOnsM4mBhmYATMI+cLcWJuxrj/vXBv
 ulnhI52/sjknQoowb2qW3sne6tTRwXNvOI49zhnGrB6xdwC8M/KbNEDHRdpOyXgN
 06A5zU9WGwkKI51iB/Hp5nrJIaaN6cd3fPNw88Uwu+lfVQDRB42dinrFS/QoI3Jx
 h8k52DjHnrFcy9WqIgHsCxP99s2tsg7qxQWlHglc5uL4A/3oZqU7aWNvaLptAZG5
 Zp3+ttIzdm3ujr3r2kqw+MrNrye7+jeblfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797506777; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:nTTkg0SF6NkPu6blvwRfWhDcQ1qIUBwgYOOR/9ohCIMy91n
 X6yor7K6Sp5v1dk1V5Sicook9Xb2+6YBnL0BAclatADT9c7jGrGi+XYX8ImQzU8y
 XrjgV8y8/S9vDVscIuUIpbUkMwgbi2SSoyJSNdAj0x6bETttBAtzvtuPUiHQkZWm
 GF9/Vml5QlTwXuCtfDWb9E4ZYNy1ER0piCS5epMc24i++kOl9sPkOnULFgcLS+b+
 N8VJAzjN8Uv9MW3u742rG1PUzIhMytkEL+pPnGNMurQGmPH1yOK0HjICMaHlvvjd
 H2CFMFZ7xhZUO97ujJuo1JDhpY9Drr/oy5psVLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-disposition,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:Xct6iznkI93oSULapbYt0IoxgkYunTTbgAJPdi/LI/w=:a1K0MbNz/vSOIselxrvgqL3U6yRyqXQ7kYkxH1MwcCs=;
X-ME-Sender: <xms:2MYja97VlyEMeg7HqiJZVQcH1xz5RpV5rr0lgt1_Sl0qvfPYEV0cdw>
 <xme:2MYja7U5FXbtWSBASUzAKX5SoeudfLv5OC7WHQ9CTM2wtc2IQlXzGubeJYsYb4IcJ
 apLYi-nLgtmxYMX2ScZ9j77kptFsEHJV6xGy98wfZys9VRy2kCzsCM>
X-ME-Received: <xmr:2MYja1IsxUq5gss6EwKo9KgsfkWEdv6QFAa5ZrHtNp1JZYXlM31oe6o8DgLDYQ>
X-ME-Proxy-Cause: dmFkZTEilb+EQvAJPVBiBUtUPk7UvS5k3A8cx2bwa08+uLVYPzpauN6oye600iGlllqb5K
 ftGXmn9r4DOvxAs7Xp9KS5pNDuC8ZT+IpYIF5HPdiKA+Y8JvK4nlEch3PZ64N7id45+1YN
 G90X+biAV/yuGtG2DopQutvttzNsEIYFbOY0rdSF5p+1t8FGkCtPYMHAQcfmSCD+Aiqbi8
 7gEQdcmDH50G25ySIEjEFQzthq1jlqeMEuDYTGI5opOxDFt/eB2Fyv8xBbpy0sBonlHhfI
 Ybv8qQpasHNpBV36X/zX4c9faGjUGYt/WOfJV0cKUnzee+gq1kIqRw5rWT62FLZf0djwtl
 DcjVhsTor1wQ//MCNSIY5d4UqNQ1/myEGkT/zPxNYRSWQ5IvViITENatMZ/fTwMXB44AAO
 PsdQ/zw+jpqF5NgQalahorby4bCzUotm6VHmjraYMl4gCq2wZ8evBDZCT93QFiAQj3Wsu8
 bkHLcQ6AeYNUCC2bLzyL1iUkFRymKtddMdWKYKFvS7G+Bc58AZ3ePRZLKpOIF0cmEoB/6s
 Xq45HW2ZdqGMqnWN+aOYbdhBvTURGrtXciQGJhMbqq0Hqk76ztpNeBGFojlTOuQrjIP1PJ
 Gwu9aAwTigXUFZ9cccCLMQkjSZXYYwnTAwuouzpvtJuKwatt75F1o0Ae8Jqg
X-ME-Proxy: <xmx:2MYja9txKWucPHqvnvSOZ4FAc4hbIlzMWV-NMEuZXsWW0smp8OrU1g>
 <xmx:2MYjayJ1ejCtIZ5qYE5Rp7fssPX0KfuLS-bQDvrgcqFXDtem3fLz8Q>
 <xmx:2MYja9NsLVEvxKqxkeNBbvKYGIa4eqCaSkSmEyT732evzMpyCCLeEA>
 <xmx:2MYja9W_vggrfmVYSJljyHNDioHk0UPGPADuIscqMJbbDBFmVvRnXg>
 <xmx:2cYja1ClXLkMNVZN4DdwaTqEmGNAMRVKjH318spjL7MooLlSd6Lx_BHN>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:26:15 -0500 (EST)
Date: Thu, 17 Dec 2026 12:26:14 +0100
From: Klaus Jensen <its@irrelevant.dk>
To: Jesper Devantier <foss@defmacro.it>
Cc: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>,
 qemu-block@nongnu.org, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>,
 Jesper Wendel Devantier <j.devantier@samsung.com>
Subject: Re: [PATCH v2 00/12] hw/nvme assorted fixes (mostly FDP)
Message-ID: <ayPGxzPwMEwKqWWC@AALNPWKJENSEN.aal.scsc.local>
References: <20261123-jwd-181126-fdp-fixes-v2-0-4c9893537cd1@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="lXipqFX8smBh3Wrr"
Content-Disposition: inline
In-Reply-To: <20261123-jwd-181126-fdp-fixes-v2-0-4c9893537cd1@samsung.com>
Received-SPF: pass client-ip=202.12.124.154; envelope-from=its@irrelevant.dk;
 helo=fhigh-b3-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--lXipqFX8smBh3Wrr
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 23 16:04, Jesper Devantier wrote:
> Fixes mostly target FDP features- and log pages.
>=20
> Notable non-FDP fixes are:
> - get feature: check for invalid SEL values
> - get feature: fix error-code returned if broadcast NSID is provided
>                for a RUH-scoped feature
> - clear OACS.NMS (namespace management) bit; we don't implement
>   anything but the Namespace Attachment command, and a controller
>   may support this command without supporting the capability, see
>   commit details.
>=20
> Signed-off-by: Jesper Wendel Devantier <j.devantier@samsung.com>
> ---
> Changes in v2:
> - change return type of nvme_get_feature_fdp to uint16_t
> - correct FDP MAXPIDS calculation
> - clear OACS.NMS; a controller can support Namespace attachment alone
>   (and we do)
> - fixing get log page offset checks for various FDP log pages.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261118-jwd-181126-fdp-=
fixes-v1-0-ed76fad7861d@samsung.com
>=20
> ---
> Jesper Wendel Devantier (12):
>       hw/nvme: get feature - return invalid field if sel is reserved
>       hw/nvme: get feature - fix and revamp NS/NSID checks
>       hw/nvme: fdp enabled helper
>       hw/nvme: get fdp events, use helper
>       hw/nvme: get feature FDP (1Dh) fixes
>       hw/nvme: set feature FDP (1Dh) fix
>       hw/nvme: get feature FDP events (1Eh) - return supported events
>       hw/nvme: NVMe FDP event data structure - ruhid is 16b
>       hw/nvme: correct MAXPIDS value
>       hw/nvme: clear OACS.NMS bit
>       hw/nvme: log 23h - FDP events, page is 4 KiB
>       hw/nvme: get log page - fix offset checks
>=20
>  hw/nvme/ctrl.c       | 193 ++++++++++++++++++++++++++++-----------------=
------
>  include/block/nvme.h |   4 +-
>  2 files changed, 108 insertions(+), 89 deletions(-)
> ---
> base-commit: c0080f56036249df4a3f56e07e90cb0e56b3fd34
> change-id: 20261118-jwd-181126-fdp-fixes-9a9f417d858e
>=20
> Best regards,
> --=20
> Jesper Wendel Devantier <j.devantier@samsung.com>
>=20
>=20

LGTM.

Tested-by: Klaus Jensen <k.jensen@samsung.com>
Reviewed-by: Klaus Jensen <k.jensen@samsung.com>

--lXipqFX8smBh3Wrr
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEUigzqnXi3OaiR2bATeGvMW1PDekFAmsjxtMACgkQTeGvMW1P
DelDUQf/ceGFEUhirb37XYwGXB9MPSDdQJxVxXlwFRDsVfioWOvAEauFfb1WTjsp
AsqfYoK1v+nbmme20cUs1QDalULMMJl8liWtaVfeB+M9Casb99D48nfCcfHmMU3S
Dwrg+/HKZWbzsKc8tSoc6DEe4bux4vbyATuA//Lpi3qStLJRGLTtNjEehST3+WmM
Z4csKWPlq3jWx42Y5QMEx/U/hm21qpjiQQTnudc18pMug8e1UnCLjRL19gfH8zCN
HtkPEhgOZO3Rk7uCe/V9XtgeyOnnLp/3vpNElrmIJ3VAw2Bo4rCA8+Vdd1kb1HFB
efmIklgtWK1hgO0IyuZ5Yo/B/r5vDw==
=W4Na
-----END PGP SIGNATURE-----

--lXipqFX8smBh3Wrr--


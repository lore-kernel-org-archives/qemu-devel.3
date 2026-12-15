Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824A0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=MGFHVHLm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SfeTS/ha
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVaP-00009F-NA; Tue, 15 Dec 2026 11:41:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xdVaN-00008P-5V
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:41:07 -0500
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xdVaK-000543-K8
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:41:06 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.stl.internal (Postfix) with ESMTP id 63E331D000CC
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:41:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 11:41:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-type:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1797352861; x=
 1797439261; bh=gdFfkp5n+JUO1tl+iYTzH2LvNSGbp/uILmWcxiHr1e0=; b=M
 GFHVHLmACeuZlkrQhCnnN0z3VwNxc64YElLSFcqCkOiLan+SZUhHIPgoVclS0dYd
 BXhfvJp22Z1QRBwfgqM1pE5Ne77Z3OdQMB86jRUvXivsMuvpqeI/sJ4kmU/8/Ajf
 prAzZaoH0vWcobtDauAO5YONWYWVru2rDQ3BrB4E9su+YwuR/gNykllqb1wm6d+t
 lcTu63ZV8LVp7M0i00FO1wqMpVVHmoyFTL6Np4Lnpql8bekAKVxDG+OHZM3qc97Z
 t6BN+0fPlwbRKyQf3tVhulMSX1s+y4OIIqsnq+wrpTOTdYQ07a2p4iJJ1ILkp+fQ
 bXJPvgjXNJAM6eSqLVJrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1797352861; x=1797439261; bh=gdFfkp5n+JUO1tl+iYTzH2LvNSGbp/uILmW
 cxiHr1e0=; b=SfeTS/haLZ3zt3f+DjWP5ruwlfKS98kRvlPEhQh9MCKwe+9adlJ
 5uZp+tReCFFRNAwzG7XL29GUpT1oGoldevjAlZlAElPG7C8LIlVF2DA11OA5qFC7
 zlcQTcaNf+i0X77rcUJ8GvzT3KTV9UOGttl4MmtBNwq4IQPgaYlHyRQMydSGW5mQ
 n1T2SaLqTbOo93hASwkotFMgVm51dNuVDTxB1CuQ64mFvk4jRDZjqHQsnQ25aEQS
 KYyKi562tNPjCZ4sh4wnbrOGiSMjmJRnybVYDt/Pc0o2XzQuSOQ4kDyIsuV/+4S0
 HgHvhISrrXQADcNVfptY/DN0wbW0WcaaRQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797352861; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:e2NfZbOPWche9eTxvnvtqX5+4FmxPoD1PjDQBw6YaNR/61K
 0cgYDq2ydvFX081/EEQD3Z2veYjPcsYvy5owG8YhYDG0SOv7XnZPaxZkjYCnA1Kx
 pIeXupKjfbdQJwGUKyXxhLZa8ciF2QJQwNxPgKQeou0vUFRwwSO0QvJZxtUG1ORH
 +GA0Sc6Xr8GZ/kv99bkdYQZ0L4ch/vJRppf3UYknzYOzS7lUCPhTUY/I1tnAKtnJ
 L4Qbw+Th6YgNf9lkt1Xlw/Gvl75TXzQGdB9z/yrGRH+0uqTAzhZW43xuTMGr9mer
 OYEXcL4dKMCcYKhRWVtAKv7WUpSZ0g5XQr2a/xA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-disposition,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:AwcSBEzRyzMMimjPy2kGOq1ME/GK3VpO5Xmn95CctW8=:M819O3H4PaCCh2Q8E/Ce92rE/MlWV0gzAHCvOn14uyI=;
X-ME-Sender: <xms:nW0ha3wuYVVaMO5q7W9ajShfgFoQrM0Nf52ErzPojNcDbrFl0iuelg>
 <xme:nW0haxg3QgsYsbOrKWKloeSilY0pK0ZHWo4uIBg26MHQyyZ9jNFpJMhGikXQo9oFc
 4aND9_YM62_06Fo0FI4d6IJGMd0T3QrIFOVAlvy35YjnmR-Xk_Hey2N>
X-ME-Received: <xmr:nW0haznhFM79qCrHt31LOyilQiCIc7dApbZMSJmwr6Wg27LotdhBuY7mbGmMBVjMJcZo994dNMtdSYZIKfoVEg--whOvOU4>
X-ME-Proxy-Cause: dmFkZTEGII4xHJPxtZcLmG9Aa98+qjKwee/kW/PpPGhFapgq1oX6XJjKWighQbeUmAu48J
 63jaGrg7BWBPuH2gz0s544804b8cGySC8uSOwoS0atLJ3CNvijaCK84jqZBkZ1eCsWl10t
 XfgGSO9CQrXoMoTeqspncTkGLGuhV1jYuDdNLeP7bIdNIDYRy2Bh7EzkQ1cRS/+XXMqpuZ
 DH1ef7FoT05Uoi4fS3Sg5+rVR6xh5sRmmiGxH3yiXORkskRLzeNbGGQASaMXmu3ZnZm1zm
 e3jmW7hdC2eOCd07j1E2RfYBerp5xlD2TJm6GALyHQZDRLYC2hMRAjkOvUPlbE2uRcbYPl
 Mh14FVmCIqsSzN+cveNkQx7gIreit1Q/swQbESow5zhIxSOFMUbNKIFdkr0Jk5hIrY46gb
 zvco4xYGIOIpqDvJVktZTTKtSGYQry5UjjQRFVr6TU8lbctPFOUvLfjF5Bu1noJQ5F+w99
 OtQzC3ndH0AHSGeidmGzDTuaHgGcbl9XI1A5ejPcMgqk0Fs4GjGp2mSVYqNdnFzI5xjbPe
 6iUt7e8sNt5nYJunH8VEKLp9KjjVZb5NWkb6JbAWwm6FvveMkq8/9jnFVeFAJzzlT4NtIw
 TEVdEOpz8DzwdFAVq81r0J82+7/V4OahBmCL5qsidDxX2H6HlWRqCjGyJ4Jw
X-ME-Proxy: <xmx:nW0ha3iJeB6uCe6vO9_J4bCDgDJFqLROunlo9wDK8lhwjHMiT622KQ>
 <xmx:nW0ha30sKVe8xxQvDG_VodMJwRRheTtpMvP0zvNg3VL-uF-ngSDMBQ>
 <xmx:nW0hawKfCdbkFkNnsfmDZ4SA3IigHJ3EFXIC4gvm_7vorSk2VMZcoQ>
 <xmx:nW0ha3zbpozuWmQP-dGNLSAqZMFVpvySZxPGu4cVce-4renG0oUL9A>
 <xmx:nW0ha767b41fkER4nq9tKQSBXHPYwJnhwyR6vdwv5_n8rOxVlcQb2coI>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:41:00 -0500 (EST)
Date: Tue, 15 Dec 2026 17:40:58 +0100
From: Klaus Jensen <its@irrelevant.dk>
To: Jesper Wendel Devantier <foss@defmacro.it>
Cc: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>,
 qemu-block@nongnu.org, Klaus Jensen <k.jensen@samsung.com>
Subject: Re: [PATCH] hw/nvme: fix use-after-free on duplicate dbbuf
 configuration
Message-ID: <ayFtmK5Tl38Fh-2w@AALNPWKJENSEN.aal.scsc.local>
References: <20261123-fix-4902-v1-1-342b8dc00fef@samsung.com>
 <baef72f0-5ecf-400e-addf-7059391ba45c@oss.qualcomm.com>
 <20261211135126.0-foss@defmacro.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="TFKOfkcglX9R5AjC"
Content-Disposition: inline
In-Reply-To: <20261211135126.0-foss@defmacro.it>
Received-SPF: pass client-ip=202.12.124.145; envelope-from=its@irrelevant.dk;
 helo=fout-b2-smtp.messagingengine.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--TFKOfkcglX9R5AjC
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 11 12:51, Jesper Wendel Devantier wrote:
>=20
>=20
> On Mon, 23 Nov 2026 14:55:20 +0100, Philippe Mathieu-Daud=C3=A9 <philmd@o=
ss.qualcomm.com> wrote:
> > On 23/11/26 11:03, Klaus Jensen wrote:
> > > From: Klaus Jensen <k.jensen@samsung.com>
> > >=20
> > > nvme_cq_init_notifier and nvme_sq_init_notifier does not consider that
> > > the notifiers may already have been initialized. A second Doorbell
> > > Buffer Config command will re-initialized the notifiers and leak the
> > > previous fds. The leaked fd will remain registered on the doorbell
> > > address and may be dispatched on doorbell writes, referencing freed
> > > memory.
> > >=20
> > > Make sure the notifiers are not initialized more than once.
> > >=20
> > > Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
> > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4902
> > > Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
> > > ---
> > >   hw/nvme/ctrl.c | 8 ++++++++
> > >   1 file changed, 8 insertions(+)
> > >=20
> > > diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
> > > index 5755aad1fa72..7b5f6178dd36 100644
> > > --- a/hw/nvme/ctrl.c
> > > +++ b/hw/nvme/ctrl.c
> > > @@ -4837,6 +4837,10 @@ static int nvme_init_cq_ioeventfd(NvmeCQueue *=
cq)
> > >       uint16_t offset =3D (cq->cqid << 3) + (1 << 2);
> > >       int ret;
> > >  =20
> > > +    if (cq->notifier.initialized) {
> > > +        return 0;
> >
> > Simple enough; but avoid poking EventNotifier internals:
> >
> > --- a/hw/nvme/ctrl.c
> > +++ b/hw/nvme/ctrl.c
> > @@ static int nvme_init_cq_ioeventfd(NvmeCQueue *cq)
> > -    if (cq->notifier.initialized) {
> > +    if (event_notifier_initialized(&cq->notifier)) {
> >           return 0;
> >       }
> >
> > @@ static int nvme_init_sq_ioeventfd(NvmeSQueue *sq)
> > -    if (sq->notifier.initialized) {
> > +    if (event_notifier_initialized(&sq->notifier)) {
> >           return 0;
> >       }
> >

FYI, the above needs https://lore.kernel.org/qemu-devel/20261215-add-event_=
notifier_initialized-win32-v1-1-0d24701dda1f@samsung.com/

--TFKOfkcglX9R5AjC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEUigzqnXi3OaiR2bATeGvMW1PDekFAmshbZgACgkQTeGvMW1P
DekkbwgAhd1nOirNiSH9jS5dX4q7KRzg5zYRS9926LrcAqqWXUZCpOGl8JtJoSmH
Xues25PLIuNKI3f5TAoLAVFP73ZzGq9Z8FrA4UVE1D1rHr2XfYr7Hnn4zcPAK37o
GYNMQjLLdZj0a6yjPcIuiovdF5RXkvt1EDwRyTPw3tvkU0zmLLhdwU0nf423inSz
3Jxyq5di4e5wpRphjMK/Wz6ik93BOKai0sg5kaeoFIh1KyyB6hV1OEjgk3DDZXQ8
oQpCOL3WNzi7CTyjjDl2pqXrNNxLQVBoZwD78FMyaYS/5zH/ti2rCuXjSwOIus0H
x9qQHvBY8WSBrBV1bff3o2jlxZvgSA==
=6ug1
-----END PGP SIGNATURE-----

--TFKOfkcglX9R5AjC--


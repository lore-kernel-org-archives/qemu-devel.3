Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DE0606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EnS9+4nh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1GO-0004cy-Er; Mon, 30 Nov 2026 08:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1GE-0004My-Ke
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:17:39 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1GC-0005Ww-64
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:17:38 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso833694f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044652; x=1796649452; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
 b=EnS9+4nh9UwtnQTGmq11ttpIH+mgG/X+7rRWQw8noj27R+UHeS5iLqLrpvSSEPtq3I
 BdibDWgpocS/VncSlJpUxHUtsreTFsT6m45QrMZA1O9DVnmUojU2H54oEqCHJqzr425B
 ty+ymWzkyTw4enshTVw7V5u8CItsGFLNHqa6bx8gPH6kJ/fFtVrzMNnYi+FvjkfU0q7D
 QG8ajq0eP5yk5o0zmIyqtXWKNXOShTjlibTa2r5VRDUAT98zL9ZH03uM4zY2JsyiyodV
 OrKFg+qtspO8ha9GgmvM22x+SYA35S2VigmIDKHL3CaPxG2B8fOZFLvRwdDfRUtDyPIW
 K2OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044652; x=1796649452;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
 b=kiBCZbaLc0QWCVRHD76inootapD3TJFqOURmQoI3HiLwM2sg6tk+FgNPan53oWSJBK
 dOZEcNrAk+7ArHw7vCcdBGCpdjynQsxD46sw4Tsc4saZMJgcQ4WNUinDR3UxDa0S4col
 zf7wTOGwPBN8hSST9hkH5w/IRbqdKltM5jb3EnLs/Z2UVEJEbgjBw+7SHEsHEar6VTMU
 Hvf7TMbQ4w3BxgIbRSrtjuO5uuEMF3S+cLliDp5ReeifZscCz8btF/Pafs1XBDQDHmJx
 87InWkTqZR9N8c403QD7Vi3uGiQKQvHKggQpaPsWz50YqQ5lwlwwle8p3elSWeEkh3Fp
 vYYw==
X-Gm-Message-State: APuU4Z/ZS1GrDX8lMGBZhqnjGf/S4Bltj5amlTOj4ErgLEFLBPBbzItu
 zQ4CWHE1LWspnY9IzrFirx13ptTudIIJBUL2MsAt6q4qIWttFxHGe2kBiX8yU3LY2yY=
X-Gm-Gg: AZFdTZc6Utu2tULxSIoODYnJon/ehEuPmlRBVf0vSep1DWTjQ2T0ZHb0ddf1DhewToc
 cgSR2QVuKoc/Jdf41bjJoPCKV6CXOclD862Voi0+RRZ0FnHf46rZEXroXEWw8ujbUk2a5tQ95iI
 IT96TRBf0pSnnvXC8CGGSjYii8oGNkOk5DLJfWYghTPzXF+5VzdxVoNB/zcVBa2ESYSnZhRxhjr
 O55dhTpWspgKdbn5+8Xmmqm9MdcvKsfmTooSyeK164ZtwshbcVGbcL9Kn0Y1AanT8BUn3w61Cbp
 DW2upFZxZv68tYfCYKDM1h1VQSi8P6dH31SX9WbLBMnGenpINXNpyKYKMglQwZkxHglvGXjCwim
 d2xjaVsw+WIlMm/YeXB3hopua3UGNZLJ38ZwDN8Jk98ppwTtklSXRJUs8V1aWdI4CC9KSaYdm1y
 cQEY9f+rdzsXqCmfIhc/zvwJ5mlGtYDAtoEtS5ukDv0bRJ4OZ4cxL3ZWWWRwUqtrMRQWDcYVKWf
 I1OdeTEsEHMyNU6jO9uOPPkVbsvL/5fjPZ7av5z0WQ/i3I6R9ydHVucRdAa+2KKNjiSYBTS6z4A
 Vg94isFllwwLUhmiHf7oTMEXmx2s+Q==
X-Received: by 2002:a05:6000:2dc6:b0:4b4:55f3:a7d2 with SMTP id
 ffacd0b85a97d-4b455f3ae70mr58829135f8f.54.1796044652331; 
 Mon, 30 Nov 2026 05:17:32 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm41031678f8f.43.2026.11.30.05.17.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:17:31 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 865E45F88E;
 Mon, 30 Nov 2026 13:17:30 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: David Woodhouse <dwmw2@infradead.org>
Cc: qemu-devel@nongnu.org,  xen-devel@lists.xenproject.org,
 kvm@vger.kernel.org,  Paolo Bonzini <pbonzini@redhat.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Paul Durrant <paul@xen.org>,  Stefano
 Stabellini <sstabellini@kernel.org>,  Anthony PERARD
 <anthony@xenproject.org>,  "Edgar E . Iglesias"
 <edgar.iglesias@gmail.com>,  "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,  Hui Peng <benquike@gmail.com>,  Mark
 Syms <mark.syms@citrix.com>,  Feifan Qian <bea1e@proton.me>,  David
 Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v1 05/21] hw/i386/kvm/xen_gnttab: Fix error handling in
 xen_be_gnttab_map_refs()
In-Reply-To: <20261124232247.23169-6-dwmw2@infradead.org> (David Woodhouse's
 message of "Tue, 24 Nov 2026 23:22:31 +0000")
References: <20261124232247.23169-1-dwmw2@infradead.org>
 <20261124232247.23169-6-dwmw2@infradead.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 13:17:30 +0000
Message-ID: <87bj765uhh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David Woodhouse <dwmw2@infradead.org> writes:

> From: David Woodhouse <dwmw@amazon.co.uk>
>
> When the grant's target page cannot be mapped, the failure path calls
> gnt_unref(), which asserts that the map_track[] refcount is non-zero =E2=
=80=94
> but the refcount was only incremented after a successful mapping. Take
> the reference as soon as gnt_ref() succeeds, so the failure path stays
> balanced.
>
> Refuse writable mappings, including a write upgrade of an existing
> mapping, when the underlying memory region is read-only, and set errno
> when the upgrade fails.
>
> Fixes: b08d88e30f06 ("hw/xen: Add emulated implementation of grant table =
operations")
> Reported-by: Hui Peng <benquike@gmail.com>
> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/4525

Again Resolves:

> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  hw/i386/kvm/xen_gnttab.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/hw/i386/kvm/xen_gnttab.c b/hw/i386/kvm/xen_gnttab.c
> index 85b324e62d0..26d1febac4d 100644
> --- a/hw/i386/kvm/xen_gnttab.c
> +++ b/hw/i386/kvm/xen_gnttab.c
> @@ -363,7 +363,9 @@ static void *xen_be_gnttab_map_refs(struct xengntdev_=
handle *xgt,
>      act =3D g_hash_table_lookup(xgt->active_maps, GINT_TO_POINTER(refs[0=
]));
>      if (act) {
>          if ((prot & PROT_WRITE) && !(act->prot & PROT_WRITE)) {
> -            if (gnt_ref(s, refs[0], prot) =3D=3D INVALID_GPA) {
> +            if (act->mrs.readonly ||
> +                gnt_ref(s, refs[0], prot) =3D=3D INVALID_GPA) {
> +                errno =3D EINVAL;
>                  return NULL;
>              }
>              act->prot |=3D PROT_WRITE;
> @@ -376,12 +378,19 @@ static void *xen_be_gnttab_map_refs(struct xengntde=
v_handle *xgt,
>              return NULL;
>          }
>=20=20
> +        /*
> +         * Keep the map_track[] count balanced with the gnt_unref() in t=
he
> +         * failure path below, which asserts that it never underflows.
> +         */
> +        s->map_track[refs[0]]++;
> +
>          act =3D g_new0(struct active_ref, 1);
>          act->prot =3D prot;
>          act->refcnt =3D 1;
>          act->mrs =3D memory_region_find(get_system_memory(), gpa, XEN_PA=
GE_SIZE);
>=20=20
>          if (act->mrs.mr &&
> +            !(act->mrs.readonly && (prot & PROT_WRITE)) &&
>              !int128_lt(act->mrs.size, int128_make64(XEN_PAGE_SIZE)) &&
>              memory_region_get_ram_addr(act->mrs.mr) !=3D RAM_ADDR_INVALI=
D) {
>              act->virtaddr =3D qemu_map_ram_ptr(act->mrs.mr->ram_block,
> @@ -394,7 +403,6 @@ static void *xen_be_gnttab_map_refs(struct xengntdev_=
handle *xgt,
>              return NULL;
>          }
>=20=20
> -        s->map_track[refs[0]]++;
>          g_hash_table_insert(xgt->active_maps, GINT_TO_POINTER(refs[0]), =
act);
>      }

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B5E606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GlONtDCy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1Fu-0002uN-IC; Mon, 30 Nov 2026 08:17:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1Fk-0002XG-B3
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:17:10 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1Fi-0005UB-H6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:17:08 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so72366425e9.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044625; x=1796649425; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
 b=GlONtDCyjaHp2EHNS30dxQ+y5LyuW1Ap+67teI/uafEBZeat3hCDCHSNkKF9xk+Luf
 yq3tQtVq8yq3Im35kY3at+i9YIK1IbjF0eVstdY0jyb2aRuH5T7HoyrQwo9/0BKfo9FE
 xzniRBL6bmzI4G+FJGqVYvwo6fqJLwaDe86QZSwepOqdCfjndxtNqCp9LM/Ehy8Tte90
 ApTf4C5rpRsOrMt+G5nxdytboDmMDvGJOBLatRZ8WIeDrOoTCDpwxJaM9Xr35RtQewmX
 prUQ6tBojR+AfrgwgwaS41J+YmWlgXalWJxgcm5wkYt7uKU0QeCxjnQd/Q5NBstWBhz3
 2YuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044625; x=1796649425;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
 b=qCTYWloZhrgp2cpJ7UGfmgrZXk/rl38aBjpyv/321sum5cXOlyogptj4T8h8Kgf9Lc
 gnqEHXKJX09zCSS/7dLk4LHoriYgCs4Dsm7pqAYJMKyLqg++QM9pqDzdZB+tXFPFElte
 XMvmwG6U2pBO8S4p4PSe/dlVUiznKOVy63C/MRQUAh2jHlXzWkSE0+tnW5fH8uDpdhoI
 IziNVuJvkJBJ/t75mnp+dlF0Qt0mvj9BXIdoz4EdlQfqGDNq9bYCcxqQBgXHq6lDN0Ai
 RQfXvQxBmjcFJnhSRUFbUSqvhugRGjiUSu70nscDNbhA74DriKi73IVz4kJAREDznVrf
 zQZg==
X-Gm-Message-State: APuU4Z9Y+3dsnOgNkDZ8+LTSf7NZf/cDwn4PED6JL8zJJko9wuB8xtoo
 MNV+5yOac1OEDflPit75OmCD801zUNTsQYy5ukwqylkD/QwwfGIFyWLKKTbD4ekhw88=
X-Gm-Gg: AZFdTZeZAor/l+BXCM2iBEa7BPejb4sqFB/bpxXwKdbxvfhDrziaFPM8OJ/bX7ZAYDQ
 G6seM+POP/SkL01gfzPQyjsPUTSARHPzkrs8c0d4a0vPh6r7Mz0eFelgy/EWUfETFkPSg/ps6i3
 tpRIVzhf/zIDgdR1evdI301kaqBKwIGDhY/6PC/WT94tVN6gubGt/A9oQu97VDzN5hO9GFN8vde
 BCBBpP23tYaqqJsTV/Lz70dWcCig+PuW3Eb4IBseEH++Jn19Ip7p2YmaWmVp9iioTsnI6BVq/9u
 HoTQU1br7uLfbue4QEGOBrrvIExkW3iDTYk/IHwWvNTWv7Ej3PAr7lSAgT+lhLzXeWA/p5smKeH
 lDWC5hCvdVfDjLwvVC4pxXOysJBQbDJrXtnwa9wuB0lvjPtZlBEhTzaK6d7OFkRVdumI1k5igLu
 7rMbpy1ecNaCXfvjrgaF510pc/JPcP2RPn5FKABqRlw2y2W0MouXO2j7Z9UNtXB2PIHlgXsISKE
 hurF+5LUiFi3AnhLTVuJnaVMW/CDGW8HURw9wPngjpZyVScqPU2mcwUK53hMsJ/fWkEegy2Yb5K
 74+rIYnA+NRYIhAlcKCd5G5cZihh
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id
 5b1f17b1804b1-4bb888277b3mr713735365e9.16.1796044624662; 
 Mon, 30 Nov 2026 05:17:04 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba3d3679bsm209449825e9.2.2026.11.30.05.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:17:03 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 80CB15F88E;
 Mon, 30 Nov 2026 13:17:02 +0000 (GMT)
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
Subject: Re: [PATCH v1 01/21] hw/xen: Fix partial request header handling in
 emulated XenStore
In-Reply-To: <20261124232247.23169-2-dwmw2@infradead.org> (David Woodhouse's
 message of "Tue, 24 Nov 2026 23:22:27 +0000")
References: <20261124232247.23169-1-dwmw2@infradead.org>
 <20261124232247.23169-2-dwmw2@infradead.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 13:17:02 +0000
Message-ID: <87h5gy5ui9.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x333.google.com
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
> When a XenStore request header is only partially received, QEMU copies
> XENSTORE_HEADER_SIZE bytes instead of only the remaining header bytes.
>
> Fix the length calculation to copy only the missing part of the header.
>
> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/3644

Should be Resolves:

> Fixes: f3341e7b915 ("hw/xen: Add basic ring handling to xenstore")
> Fixes: CVE-2026-61403
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  hw/i386/kvm/xen_xenstore.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/i386/kvm/xen_xenstore.c b/hw/i386/kvm/xen_xenstore.c
> index 0dc0edf3bfd..7d6d6d5cbb7 100644
> --- a/hw/i386/kvm/xen_xenstore.c
> +++ b/hw/i386/kvm/xen_xenstore.c
> @@ -1218,7 +1218,7 @@ static unsigned int get_req(XenXenstoreState *s)
>=20=20
>      if (s->req_offset < XENSTORE_HEADER_SIZE) {
>          void *ptr =3D s->req_data + s->req_offset;
> -        unsigned int len =3D XENSTORE_HEADER_SIZE;
> +        unsigned int len =3D XENSTORE_HEADER_SIZE - s->req_offset;
>          unsigned int copylen =3D copy_from_ring(s, ptr, len);
>=20=20
>          copied +=3D copylen;

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C31606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOJ540Gg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ3Hh-0003Tf-40; Thu, 03 Dec 2026 04:39:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3He-0003OG-US
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:39:22 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3Hc-0007qP-VE
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:39:22 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c50d3ac6b51so125987566b.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:39:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290759; cv=none;
 d=google.com; s=arc-20260327;
 b=QMOxaoI5ZdbOl2mRoal/Z2eQfWKnUriX3KvMZimH8gpWKYulwMICcLduYY33016GY0
 LqpPG0AltJqI1+5/vxzTFDGop0DueOPNY7oa2f8nabmvajnJcL21YrGMdX9o8CSmdopu
 Vjv8VtGUXqpo/D+7xuSAbhfvTkiPFEFnPM0XKUijOyuHNVLj3Cq1YrFzjcvqrBcxs0zj
 2Li/itBYXXYirXG7TPCa5ZjPQQZTO+lUuCFz5rZjO6d/84m77qbWkWGvNQlTvsVjt0oP
 ggucPTHT6xoj7Rop2iLhTszor9x3rj1jKXv3vTbXJEI+g0UyxSmxHuOmD+Kr9EP0J1zw
 rCsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3aJFr5yq54DDocGW7NGe+hESoC8prDjQGqloB1RGiJg=;
 fh=7Szy0Du7zjaUY/wY0xo8ID5JvzcM5WaOz+8Hpsx9nHQ=;
 b=Fg4zKBLO2vGsfH+pbBeikjAyVuOav8lZtAfRyRjlm5ZD8e+n9GPTqj1iildQzZPGJa
 aU/6SfuO6tPU4IW7rAR/RjgTikRPCdh33+Y93qYedrQxrrcbu5o3wy8N3w+OC71y3zfk
 xbMU4vOf5QY6GLcJaumL8fP4+LUas+SJfT+N2r43dkULHV4QUwAR1vliZ614AARTpv7i
 NcipltR7kf9Sql2b86kYKPJu7YhPpU3RbFkkY5DOsg3WPY4v0ACOyOWjIuoewnPYfL6Y
 cP0IcNZ3rUtn7J+i8RRVts6E9TAGE4q19INaOsuTTDoX1mECoJ6wdL4vVbhp5RO8y9/O
 fVuA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796290759; x=1796895559; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3aJFr5yq54DDocGW7NGe+hESoC8prDjQGqloB1RGiJg=;
 b=QOJ540GgkRYGxW89p+/t9UOU4oS/MGRGlodVuRJg/qWWAIHdoXQERZZwvwW/IQ/PR8
 DZvdsiiapECBHm3vvsuOO9Jt6wsOqhoilLoUfqT+e9eW4b2PTruO2nHWyxdd5/qGPGv2
 4wfee0A1jAl3BaiMg1rZBa8t/n4ZvJeHE92xG2urpOrA+j24hsxRlGpKIKn/HP0m2ODc
 qrQQQ3xFZigY1ME7pvJ2lRvbWUqgOXgvcTwtiIVqAiuGgnZYGMDZCDT0oknD/QxTPxni
 JKbZlBpHXoP44eXKnW91mVsKxnXgNgsYR36hhBAdC1KZI7CGvH5wP4Aobs39vkaMe5WA
 Pttw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290759; x=1796895559;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3aJFr5yq54DDocGW7NGe+hESoC8prDjQGqloB1RGiJg=;
 b=SJsJte7CAKQZRStGWEphbEkdLo6581tEKQ5OkfGvEOT74ZVpORW2xGGrBfiG/YWvlZ
 AO4zxd3nYp33T3CK4jtZSTR6gcTJ99bTIqY+Zb2WsV9c7VE8PkIo9Kr1xjN83EeZvtGg
 c++4ufQ+qGhxIlMRRK7hxRSnJnbksLEn/mxw2iIwJpWp7+mGmpUU8JNMVTieEO6ryijE
 RXgnc6xidkz0sw3eiGc0dYZ1jlEXQFXyY+jH9Y7w7HbbCOt/G88fVYzHj4bSYvrogU/h
 qdfYOYOlTGZ6NRj6WLGt385p61XLtxkZKNWfcg4NFkHfGOTicdZQ+d8+iGrM1NOC2YNF
 myBQ==
X-Gm-Message-State: APuU4Z+PigaVTHUGBLxydOdjNEIouby57EkaDhQ1lmol8mmOJthWb7vj
 x2SJNWbgZ/U8FqCwMX1CYaHYLjysMwdVNt7RTNpQet+Dv9hegC0Xof2l5k8T2srKGxX8TLHlya4
 TW0K21iJ36DgVupEBZjC+Fx6ElYbh8qODpA==
X-Gm-Gg: AZFdTZc7Z6VQtzLGEyEVTHyIFCH/HNRUZjl5fiSz5VA/D43ajPq+GWWRov99/mJWlhK
 X0vFYu0BkNBVlZggSAWJcdPugBDTFTm1h3dB5ys/ZTY0B56hXz8WZXydYYcQ4LEsM87wqL9WJ4V
 YAYFvpBuDExfBJdpBFlF/HoLPqyIL4KVDTO0iGWJgK9vFmtPLNEVMUdiVxLFU1lR99g0+8cncIS
 jcr24L51C0/bhCy0EW84LYjwAIHxEITDPXUTwwDfDM+B5NP0bIxv3LyAHCg/TN4GOQM00wFfI1B
 aryqEz1ssLV+Zv0NUr04QrB9xqk/OsRtRlJY3y0qlysnZHQBBPvRq8bFO/3/2eFIKgTVnlHv/zS
 1T877ZTVxAyH58NHlkf6us1pMWVc08BDIroWLzZ3mKvTZqSJP4wL7bCyPmsi1WaUA5sWucrlbho
 yH/PAuE9GGGk3mX4VLhg==
X-Received: by 2002:a17:907:3f8a:b0:c4c:a409:5aa3 with SMTP id
 a640c23a62f3a-c5248ff3f3cmr108288466b.17.1796290758773; Thu, 03 Dec 2026
 01:39:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203093600.11378-1-drifabdelmalekmohamedsaid@gmail.com>
In-Reply-To: <20261203093600.11378-1-drifabdelmalekmohamedsaid@gmail.com>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Thu, 3 Dec 2026 10:39:07 +0100
X-Gm-Features: Aa3M54rkj_gTpPFpb8wPrXM8hdE7b6ZXtiyM4Ba3UNiEvunM7NPx0K4MzHe-2XI
Message-ID: <CA+xk8n8hoQcPW1HsJb0=wJe_RqGKAAftfkyEVeTeiMbAZGX+KA@mail.gmail.com>
Subject: Re: [PATCH v2] Replace qemu_mutex_lock()/qemu_mutex_unlock() pairs
 with QEMU_LOCK_GUARD()/WITH_QEMU_LOCK_GUARD() in functions with error paths
 and early returns: xen_evtchn_bind_pirq_op(), xen_physdev_unmap_pirq(),
 xen_be_evtchn_bind_interdomain() and xen_be_evtchn_unbind().
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-ej1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry, bad title

On Thu, Dec 3, 2026 at 10:36=E2=80=AFAM Drif Abdelmalek Mohamed Said
<drifabdelmalekmohamedsaid@gmail.com> wrote:
>
> No functional change intended.
>
> Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gm=
ail.com>
> ---
> v2:
>   - Rebased on top of current master (some changes from time of sending 1=
st patch)
> v1: https://lore.kernel.org/all/20261128103100.357-1-drifabdelmalekmohame=
dsaid@gmail.com/#t
>  hw/i386/kvm/xen_evtchn.c | 62 +++++++++++++++-------------------------
>  1 file changed, 23 insertions(+), 39 deletions(-)
>
> diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
> index 5a986c1e2a..5d09d52ba3 100644
> --- a/hw/i386/kvm/xen_evtchn.c
> +++ b/hw/i386/kvm/xen_evtchn.c
> @@ -1916,29 +1916,26 @@ int xen_physdev_unmap_pirq(struct physdev_unmap_p=
irq *unmap)
>      }
>
>      BQL_LOCK_GUARD();
> -    qemu_mutex_lock(&s->port_lock);
> +    WITH_QEMU_LOCK_GUARD(&s->port_lock) {
> +        if (!pirq_inuse(s, pirq)) {
> +            return -ENOENT;
> +        }
>
> -    if (!pirq_inuse(s, pirq)) {
> -        qemu_mutex_unlock(&s->port_lock);
> -        return -ENOENT;
> -    }
> +        gsi =3D s->pirq[pirq].gsi;
>
> -    gsi =3D s->pirq[pirq].gsi;
> +        /* We can only unmap GSI PIRQs and emulated MSIs */
> +        if (gsi < 0 && gsi !=3D IRQ_MSI_EMU) {
> +            return -EINVAL;
> +        }
>
> -    /* We can only unmap GSI PIRQs and emulated MSIs */
> -    if (gsi < 0 && gsi !=3D IRQ_MSI_EMU) {
> -        qemu_mutex_unlock(&s->port_lock);
> -        return -EINVAL;
> -    }
> +        if (gsi >=3D 0) {
> +            s->gsi_pirq[gsi] =3D 0;
> +        }
> +        s->pirq[pirq].gsi =3D IRQ_UNBOUND; /* Doesn't actually matter be=
cause: */
> +        pirq_inuse_word(s, pirq) &=3D ~pirq_inuse_bit(pirq);
>
> -    if (gsi >=3D 0) {
> -        s->gsi_pirq[gsi] =3D 0;
> +        trace_kvm_xen_unmap_pirq(pirq, gsi);
>      }
> -    s->pirq[pirq].gsi =3D IRQ_UNBOUND; /* Doesn't actually matter becaus=
e: */
> -    pirq_inuse_word(s, pirq) &=3D ~pirq_inuse_bit(pirq);
> -
> -    trace_kvm_xen_unmap_pirq(pirq, gsi);
> -    qemu_mutex_unlock(&s->port_lock);
>
>      if (gsi =3D=3D IRQ_MSI_EMU) {
>          kvm_update_msi_routes_all(NULL, true, 0, 0);
> @@ -2095,7 +2092,7 @@ int xen_be_evtchn_bind_interdomain(struct xenevtchn=
_handle *xc, uint32_t domid,
>          return -EINVAL;
>      }
>
> -    qemu_mutex_lock(&s->port_lock);
> +    QEMU_LOCK_GUARD(&s->port_lock);
>
>      /* The guest has to have an unbound port waiting for us to bind */
>      gp =3D &s->port_table[guest_port];
> @@ -2112,15 +2109,14 @@ int xen_be_evtchn_bind_interdomain(struct xenevtc=
hn_handle *xc, uint32_t domid,
>              if (kvm_xen_has_cap(EVTCHN_SEND)) {
>                  assign_kernel_eventfd(gp->type, guest_port, xc->fd);
>              }
> -            break;
> +            return ret;
>          }
>          /* fall through */
>
>      case EVTCHNSTAT_unbound:
>          be_port =3D find_be_port(s, xc);
>          if (!be_port) {
> -            ret =3D -ENOSPC;
> -            goto out;
> +            return -ENOSPC;
>          }
>
>          gp->type =3D EVTCHNSTAT_interdomain;
> @@ -2130,24 +2126,16 @@ int xen_be_evtchn_bind_interdomain(struct xenevtc=
hn_handle *xc, uint32_t domid,
>          if (kvm_xen_has_cap(EVTCHN_SEND)) {
>              assign_kernel_eventfd(gp->type, guest_port, xc->fd);
>          }
> -        ret =3D be_port;
> -        break;
> +        return be_port;
>
>      default:
> -        ret =3D -EINVAL;
> -        break;
> +        return -EINVAL;
>      }
> -
> - out:
> -    qemu_mutex_unlock(&s->port_lock);
> -
> -    return ret;
>  }
>
>  int xen_be_evtchn_unbind(struct xenevtchn_handle *xc, evtchn_port_t port=
)
>  {
>      XenEvtchnState *s =3D xen_evtchn_singleton;
> -    int ret;
>
>      if (!s) {
>          return -ENOTSUP;
> @@ -2157,11 +2145,10 @@ int xen_be_evtchn_unbind(struct xenevtchn_handle =
*xc, evtchn_port_t port)
>          return -EFAULT;
>      }
>
> -    qemu_mutex_lock(&s->port_lock);
> +    QEMU_LOCK_GUARD(&s->port_lock);
>
>      if (port && port !=3D xc->be_port) {
> -        ret =3D -EINVAL;
> -        goto out;
> +        return -EINVAL;
>      }
>
>      if (xc->guest_port) {
> @@ -2181,10 +2168,7 @@ int xen_be_evtchn_unbind(struct xenevtchn_handle *=
xc, evtchn_port_t port)
>
>      s->be_handles[xc->be_port] =3D NULL;
>      xc->be_port =3D 0;
> -    ret =3D 0;
> - out:
> -    qemu_mutex_unlock(&s->port_lock);
> -    return ret;
> +    return 0;
>  }
>
>  int xen_be_evtchn_close(struct xenevtchn_handle *xc)
> --
> 2.47.3
>


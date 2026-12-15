Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A1D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vkKHf76l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdPXi-0007Ko-Cn; Tue, 15 Dec 2026 05:13:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdPUU-0003py-Pw
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:10:40 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdPUS-0005mh-2R
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:10:38 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-675617e81f9so593097d50.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 02:10:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329431; cv=none;
 d=google.com; s=arc-20260327;
 b=XhhWnCz2U2Yydfni7/ngbQNWBJ09hOZCkep2UubeXFdb6LWIQvhMDL86dqwDyp6F9A
 XTYRDDD4RJIVyEtNXtFOUZ0wUzJh1fl6a4gkEYw4XVgQ2Pur0k7Y2N5TQWyyzM8T0GP/
 WmY/dhA3eEeAtvbDkUgYVZ7GqY7y/idf46SweiQbZCPAil+44fWyfJb5y2NB5AIRSGCW
 E+pdRyv4IqQRsdX85SKVLjDxKSpubgLRApd57l4hWGIr9A3/EMPFTefq5FfK5tb6gdZn
 +rnJJbQcfP6FDihH67LYIjk6czH1cFI/sdiMTziPfxtg3qXGa5rxo3TVwQvtXy0bw6V/
 QvRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=CGs8d4Y3ksdGr3Mq7pq+slDlcpQsV9C1yoiX+l0v/a8=;
 fh=Q6ayU2yNat4yzV4/a0jKF8C2/b+C2R1PsXPBwZZElWs=;
 b=iRPg+ch6Y/XAVzHr+kSZbS50/E/xrX24o6OGPftmrU/6V+G0g8jupswFzbCorqSWLN
 PVWsE+DFaswp7IUvIFs4o8QpOtuQmU+YuALrdqYFffBCzVsMCS2YCH8IlRDT8QRnJws6
 f6+XpRgo24JwsdfejLw22CLgeYNvBDgS1sFpp8RvscJazziBrMyfnUEz5T9GdfvoPCfx
 DodIxHvl/bugKPR6xf8sk02dA4RH6WI3L7Y+w9z5kTY4SZg0ITgjSoRZIOdQ7Wujms2p
 u5vEimVA7i6okgR+Lrqv8CIoVyJVf/KAZeXrdE4tdrvka2aFCZITaU81xwx7o0/s7xyv
 FHzA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797329431; x=1797934231; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CGs8d4Y3ksdGr3Mq7pq+slDlcpQsV9C1yoiX+l0v/a8=;
 b=vkKHf76lCwKKd++VAgLiWmjCo+2SYya/Ci4BkNeJZKlpiGQGjQtSG/HH8gxpWAqZsS
 Blyk5H02Ptft+HtCZunw5gV8s37vK8kGSChZpdWcbzxkuOQ2X2zHHs6X4nKVWgWAiCCk
 QlcaYF4WG9B5niv29hRCP+hgyLvLH4A5vVKpcxh9o9qrOGrweV8xUwKnhbCzKEVOafJS
 bY+rtulN3+VMbkZUW8KnukuXjzjmTuETK39lnd77bjAsZvTjKynUH+HIVASfXvYIDwcm
 7zyQODMGNkUKJ+Omp9WN+TOEOsRa1xhvz2xM1b2IZ3QQCfCjJKAL10Tlf8JEN9Mrdy8w
 JPtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797329431; x=1797934231;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CGs8d4Y3ksdGr3Mq7pq+slDlcpQsV9C1yoiX+l0v/a8=;
 b=tp3hqO7FCMc9d2ATZbFjWvwyL6aaLBxO+e/Kwtuj5AwMn/+YpSR18HMeImC4u3G8ac
 hlM6po9ZQ2ZGgWDQClpwHo76mARUahOo+mtglJXC22gWpO8HujHLRVq3PJ2mVtY20Mfv
 XFhrBs9ZamqtHBJUhaREE98JKMtbZFuY8hXldGQ11Ok8ypFH8v9LSVcnTS6IUPT9Rnbi
 69GdfdwwhMg/jn8P54yaGUNyW/OienBdedTxyU7LrzRwA6dcjbhDH39KZT+fR2Agez33
 Qppgm4SxGG+dBYN/L/vuIL2VrVZ0miOqbIdP3qDHntiAYpw2HttKkmQHK6FFVGHLJM/J
 6cpw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzbdGW162vpW9rGKDgG7mSS7IHMeL6/QxszulaQULg3jZKRX1Ze7Ezm0PjBNCjJCvkX+vDDMTTUYU5@nongnu.org
X-Gm-Message-State: AB4q+uFHqCjZFSfZcr+KeV1GoufUu1LhrT9461myg7n+dkF/q71QfKpM
 jeG45Qal27keM76qOLoDNtidy99L4MK75/weZd/vf+9tZTPU4Gw+rjjqZCi0XvbnDB7nElQNgwh
 hSQVGjJJMLAd3ZxM1+g3R39q8krZv9KsdVM3nwNu27Q==
X-Gm-Gg: AZFdTZcOqmxYWupz9pqlcGvaA782ZlszaSVuHLs6VZ7VC8ZVYC92/1aVSZ+0zM+2Es1
 Ttt/25WBwgrxzEcUOBskdtf7SApRDiYjhHS+FCNKNhrzD/ztZAuITjzn8mU218kdUoUdnqB8nPc
 8ZClKDFYQ+x8ZJV296Pp5byGCPKheXt5e+P2hGLug68n2GVfpDqI0lMq6pMK9Xod1TtLAx3R/ns
 GZPfpnlZnxbMZIG0KJXxK/3/riuPgDhUn/1TtpLPGIoeXy/TLIkKj3fbp0ThiDUMJc9SAO9Q8Xv
 qV7MvFgrHztWdEOqJJNCLHvopaJlPoDrOUcCIfpy/TYV/XHRV45jHUyKfopli9ABoq++f33Ttju
 x7y4WgIhq46hfbUpatO43QWSHNFqCVHqqzCJyXsilVAYk6nCc9eKBG5YcsNMssuD6uHF8IDdZ7S
 k8D8LAtSozEIjR4IzgRBpVlZtZ8Ae83fU1LOw3bb8hQQ==
X-Received: by 2002:a05:690e:418b:b0:67c:11a9:bbe1 with SMTP id
 956f58d0204a3-68094450e5fmr470209d50.105.1797329430999; Tue, 15 Dec 2026
 02:10:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
 <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
In-Reply-To: <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 10:10:19 +0000
X-Gm-Features: Aa3M54pdhGB9wy7IrlJfWhP9Gsw93h6xCqiZ6K9XaDYomeaQg7I07JS0r6oH7Pk
Message-ID: <CAFEAcA_vDo-75WA20w-O3KEVCwgyDFbMzGpC5HbfHSd9New++g@mail.gmail.com>
Subject: Re: stable-10.0: please pick 88b73373110b + 63b2c8de7139 (SVE2
 UQXTNB/UQXTNT wrong for 64-bit inputs >= 2^63)
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Abdallah Mohamed Fathi Saber Afifi <abdallahfathi@aucegypt.edu>,
 qemu-stable@nongnu.org, 
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, richard.henderson@linaro.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 19:31, Michael Tokarev <mjt@tls.msk.ru> wrote:
>
> On 12/14/26 21:46, Abdallah Mohamed Fathi Saber Afifi wrote:
> ...
> > Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose code is
> > still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB and UQXTNT
> > on 64-bit source elements use
> >
> >      #define DO_UQXTN_D(n)  do_sat_bhs(n, 0, UINT32_MAX)
> >
> > do_sat_bhs() takes int64_t, so a uint64_t input >= 2^63 becomes negative and
> > saturates to 0 instead of 0xffffffff. The inline expansion (gen_uqxtnb_vec,
> > unsigned umin) is correct, so the bug only shows when TCG calls the helper. On
> > my arm64 host that happens above 512 bits, so the instructions are wrong at
> > 1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are correct.
>
> This feels like a somewhat niche thing, no?
> I don't know what all these instructions does really.  And at the first sight,
> the change looks completely innocent and not a candidate for stable at all...
> until one reads your comment above.

These instructions are all various kinds of saturating arithmetic;
UQXTNB and UQXTNT are "unsigned saturating extract and narrow", i.e.
"take a vector of elements, and for each one put it into the new
vector as an element half the original size; if it's too big, saturate
to min/max". I think they're probably mostly going to be used in
hand-coded DSP and other processing type operations rather than
emitted by the compiler. So to run into the bug you need to be
running QEMU with a non-default vector width that's so big that no
actual hardware implements it, and also running specific kinds of
guest code. This probably mostly affects people trying to test their
code with QEMU to check that it can handle high vector widths.

It looks like we did a cleanup and didn't notice that the old code that
we were cleaning up had a bug that the new version didn't. Taking it into
stable should be fine I think: probably if we'd noticed at the time
that it was fixing a bug then we'd have cc'd stable on it.

thanks
-- PMM


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EF0606A338
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2O0jXLn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVqP-0004VY-1W; Fri, 18 Dec 2026 06:09:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVqO-0004VG-24
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:09:48 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVqM-0007jS-G8
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:09:47 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680c8b8d529so969673d50.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:09:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592185; cv=none;
 d=google.com; s=arc-20260327;
 b=eQFFMd0hkxXfTdzhrfrCg79TXErBviFNMCFDfijUq5E6JiQFfjWUnF3Qn6A1H+YPAr
 HogrS92EAfbX0aVcC4Ocx6JCh+LkV0UqQRTlIS/YZmzVEtBrIXo8KrwS+Gcy8FFWLkDW
 6dXd6Ip9pJ91vY3n+M+Ex6qewLhre1n2iPnNxMzTaJiwfVT0iZYmu1Nd4mtgCBjzvTby
 25jWroBHrmq4xBchV0ittLcAGjsXE1lj5ntFBgIJpDDZYFzntHqmZltEJjiIpcX0ynQF
 SStv3hgQh/XK70lWwU8bAq+27R7/ry76bjbTEWx9565w1WLcewDV4YXKITHGrjI0n2ee
 QDOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=7wpPTRORpc3sg+K8mbGHHZ+C/0TBT5wdwg+Iz4/Xsys=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=inTS5F2yO9bZy3O/x9fKfzrGKkaKuKRr/F3aAMRBqUnwnlk+1c4AAHLNULz6bNZDE0
 TNFUhn8Sf+yk8Tg7P9AakdEqFakwFmoN0tFRynLyLBbrTxtOZ+y1bdXFEX/6RdGFn2Rt
 ytK6F4V/vfVFWwOMLFIv/topBgTw9eES9Gvrdil7yxYnrW4saaUVLNOpHEM7+ZlpklJZ
 M3FmYPiip8awXefZAjlaZbbqCPVvkvGMcIqTJXKqrB1037dEE9VehRzcspaxjwGhtcMx
 ZlmOHduqFDc4baNpMT8v4V3PKaNe/z7g/0hIZeoSMcOSWyA3Csvr4Imd/M/TuHHRO7mZ
 nZ0A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592185; x=1798196985; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7wpPTRORpc3sg+K8mbGHHZ+C/0TBT5wdwg+Iz4/Xsys=;
 b=o2O0jXLnp7zivSIhLQaYVxrtWq7rvK4bE7Z1hf+130PS8K2/NBtyGeU/vZSVl6mV+K
 rb5EE4Nk4EbS/6+3yKlODdbkBpjpP7Cko3teImQKquEIY7ctdWCldCTA8ngWc+vRyMu2
 eyk6PzmHiAQHRgzdR8lQTMX1uZjQ823ZezNddCBLAGR8xGNaw+fSUasFfIwGDod7xdxt
 RO6zwVKho2rWC5IPGyNmfNM5Rp3ztbYrXgG27H6qgxPIb3v1k6sdC9zBUJ+cSZScY/w2
 8URd/UTj9FJjXV1CpEAyPV98DkMujpsoUU1NGDWoVCy2CthK+s3u/YHtrzm5OtQJSMVi
 JxNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592185; x=1798196985;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7wpPTRORpc3sg+K8mbGHHZ+C/0TBT5wdwg+Iz4/Xsys=;
 b=RWrqIoBoAnHvxyQgQj51VIauElOrPyvLj8tTn5ey5N+s74UWpUlj5FEgXUEVqJn8+N
 Y8J5LVZXN0Q5HL+s/hQNIvDa0BHdlqqBmV2Gzvpt+kDuQ7EYvTpqw6sqeq5gT/b40oqM
 F8q4oC02D8r7GSnlMPRzUWKbL7QVju5YRfElLt0aKVq29Ve3BScFeYmeYMUD/oL6DO11
 730RFPj6zMrZRo/uHtbMoCFTx3tKQVhQ1lZ+8mRSRtgochYw1a7B4HnJZidSm0RKgzgQ
 WjSRTRU0BJ6vM4PETneSWaKbqhcWDfgz88+Ng0wC6+pwh9u0GUTWxVwxUyDPM91AHNCS
 yFGQ==
X-Gm-Message-State: AB4q+uGQcyYjtMnX9HLDACmWGeT2NMazdkVuVi/2k+7MgS1DBo9R09wL
 z++iI0qrB6DME3iKZUqFAREiSbn7mp8SlTbtkhQapnxYVeSmOFIHE3jyTzoDW7uu0XKMDuhEEn6
 qahHXcYIuZbi57lrYn9cwhkjRgj0wrRAg7dNSStmgWw==
X-Gm-Gg: AZFdTZfkLN5yj7z1gZvaC0FNnur70nBg0TRG+C1/xV5yJ76kRrU6WQrzZXuMib9TUx0
 DbyduIF3fRI4MQVTXXKDXOTcHlATD9z1kwKLSWBIWOEL4s2SxbgCj9MJ6ZKkDy+dCEHmx9bJOuB
 rQl+1aGSOLrMX5VxlwvDg/ZPKeDg1ED1Hiz1/OL8H1lHKu4FwY+Bcj0WWMUt17/9DrkOV5m9XDM
 9i36KVOczV24fW53h3biJQpjE5zLsU3ztBU7RZkber2SU7plEfKiMlZsX8wDnTYIigU6w7ON/VZ
 jP6Px+OcMLvy1NrMUpKL5rmTq8tEs4ifMRyZzXWwsY7RKNTJT/1qJRRECUECuo+mWB8Nwoa9Btn
 XnBKJT52ZJYvUOEVRc7qC6AhRDx2FyUGfckEBJfDAsTjXTtTGn2AaIS0Z5X4CnemOzuoiX47RPX
 EYLB+Zxwx3WK6assQWYj/Gao7tCvatiVCrm11yZC9rPA==
X-Received: by 2002:a05:690e:168e:b0:680:490a:47b with SMTP id
 956f58d0204a3-680bd375140mr2096247d50.15.1797592185049; Fri, 18 Dec 2026
 03:09:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163242.393469-1-boxzxd@gmail.com>
In-Reply-To: <20261217163242.393469-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:09:33 +0000
X-Gm-Features: Aa3M54onpLxwWA0SrqM73O-aYs_Pk17YqfJrK4xeCUYKv6YHtfEAdvoPBYzTbQo
Message-ID: <CAFEAcA_wPJvmwD7DLjNZZZ7D=Y2iYZUOV0jeDmMSRoSZ_n6k8g@mail.gmail.com>
Subject: Re: [PATCH v2] target/arm: Avoid 32-bit shift overflow in
 tlbi_aa64_get_range()
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> In tlbi_aa64_get_range(), num, exponent, and page_shift are all
> 32-bit unsigned ints, so:
>
>     ret.length = (num + 1) << (exponent + page_shift);
>
> performs the shift in 32-bit arithmetic before widening to uint64_t.
> With FEAT_TLBIRANGE, num is in [0, 31], scale is in [0, 3]
> (exponent = 5 * scale + 1 in {1, 6, 11, 16}), and page_shift is in
> {12, 14, 16}:
>
> - For 4 KiB granule (page_shift = 12) and scale = 3 (exponent = 16),
>   num = 15 yields 16U << 28 which wraps modulo 2^32 to 0 instead of
>   4 GiB (and any num >= 15 truncates).
> - For 16 KiB granule (page_shift = 14) and scale = 3 (exponent = 16),
>   any num >= 3 overflows 32 bits.
> - For 64 KiB granule (page_shift = 16), scale = 2 with num = 31 wraps
>   32U << 27 to 0, and scale = 3 shifts a 32-bit unsigned int by 32,
>   which is undefined behavior in C.
>
> Cast (num + 1) to uint64_t so the shift is evaluated in 64-bit
> arithmetic (maximum shift count 32, maximum length 32 << 32 = 128 GiB).
>
> Fixes: ab1cdb47bf89 ("target/arm: Introduce tlbi_aa64_get_range")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5101
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---



Applied to target-arm.next, thanks.

-- PMM


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C29606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pCNT0Go/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSlW-0007Fv-RN; Fri, 04 Dec 2026 07:51:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZSlV-0007FR-Lg
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:51:53 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZSlT-0000jk-Oy
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:51:53 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso7030875e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 04:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796388710; x=1796993510; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=w9lPXSe1tTtKXxiqXqYUOvLsxN7Q98vYuuxuiEu48R8=;
 b=pCNT0Go/XKFC7wld1n4VKiwNzf9EzdgWeLDc1VEoTM0beZ4oB1MdGGbBZBvv5iyQ3t
 BxQqUEDAujWuLBQ++XmP2Qy1q6YLjxi8qbpBsdTdd/elvLvUpsEsNoQoX+zmuYqQKfFP
 1r2P43Z9+PSjeCeSgs6HbrrkHwebOUH+HZmjw2goWKKKQjGhVr4Cy2+qQcCS8tHnxSTc
 tcxSVB8KCM4a8kNOLHND87+cSYuNr6wcGAes4EQuIl/AiY+eZueon2LLkPwHGzMMmU4B
 derv1+IWPQFWedJdxKdEnwSySDAXP3StcPSPGBbHBEdAZRWw8gD4MNdsaG1Yb3ASkIxb
 LO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796388710; x=1796993510;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w9lPXSe1tTtKXxiqXqYUOvLsxN7Q98vYuuxuiEu48R8=;
 b=HOgDMEof7I8gHdF7Tba12NS1AuK4jXEoOVP5Z59MMjs06FbZ43nNmysB2nOOFdUoFh
 1M2xHW431frkzjugCX6SlRcWkL6cuEK5+WiB3GZjcCDZNevBNYaPSFASHUPf0Kb9RKF8
 96KuSAXF5mxC74AuVuJm8rmBeipP+EuaNQRddthh50JGQTvQrAQ9l1DyGEyJGmfjno8b
 D/LD3sgxSWtvr/OVYO7+BqpqrU14bLICbuX585t8yr42uNBUdEu2DNyMqdrk7Ol2Rmfc
 qr+3eodw1PHXvJXgiPMKk6OWLNg9TLmIoYA0XpvcwNgBwhQECqBMqZXWd2h+6QLObpSz
 SFRg==
X-Forwarded-Encrypted: i=1;
 AL+hErEdOZ1ljzLUvfT2CP07E0GIXWGvZVh7YhFCAvz6o66N/CIcF0Y3R9uMHjRk4jy4v7ipiHPyezVtcOLa@nongnu.org
X-Gm-Message-State: APuU4Z/aM3xy7k8zKraQxXwa0l/pb6kuKpQDyuNv2YNx88uJesla1/oD
 wIlalZgEgKcNiOjCT5bh1djjay109qxYGDrwtm8M77aSaukJBPhEDdbD38hsvGhkr2E=
X-Gm-Gg: AZFdTZcbClqBL8u+60ygfKrgUycE7Nr8AKXg99WA79N0wfgWYyoEOC7jwz4a3+WnFwS
 bwS4493lkfvYp4qoa1ELaAxpLz4hJbcrtcxJF5IXr6MuV9GInvMX8uwWGacUMNvBrzR3jCwhHYa
 Bo5drylCB8CmPc8jdtBAjVNxjmSVkLaL96ioXZESRV0Z6u0KDSAL7zNRbRfWb5ayFGCk+GSoJhq
 JyKG9GvT2/bYSD5w84c3b3ADv0n2F5m8dxBy+7GbzFaECu+OXguWb6fq3+pgqsoxdtcrSS4itWC
 5Ip0Ajfka+SV7gLma7hgvoiqwiG2oj+hHzLqiYD9chiaHkCp31z3lg9yPScEeOl/KinGo5lRSMg
 3kHccdx2yU7wk+lT7mwvKTfD3tiVNGB/Ny9ylPW7S2l9VkEKc1+BVZEjZ/+lUTK55YZhySsVHv9
 dAXJJ8KsvrtEtg9m3XNEWLHo67IHIXok/pxtp2G1T6noVMTo2WeBiBiwe+IS1BT2iMN6+QvxPcF
 rgNPbn1MRJqCUIUscHbjtFsvZpEF3hL/R/hWREoHQOM/yaTCyAO9kXMUhJJeW1meLy2ipZ7S+c5
 l346aJ/dFJM1/vxM150Fu2ot7YHI
X-Received: by 2002:a05:600c:4e42:b0:4bb:875b:f23f with SMTP id
 5b1f17b1804b1-4bbeb90f3c6mr39843585e9.33.1796388710192; 
 Fri, 04 Dec 2026 04:51:50 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff53b41sm175818025e9.0.2026.12.04.04.51.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:51:49 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 289FD5F8D7;
 Fri, 04 Dec 2026 12:51:48 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Honglei Huang <honghuan@amd.com>
Cc: <dmitry.osipenko@collabora.com>,  <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 <Ray.Huang@amd.com>,  <mst@redhat.com>,  <cohuck@redhat.com>,
 <pbonzini@redhat.com>,  <qemu-devel@nongnu.org>
Subject: Re: [RFC PATCH v8 4/5] linux-headers: Update to
 v7.4-rc2-userptr-v11 for readonly blob (!UPSTREAM)
In-Reply-To: <20261203014352.1792475-5-honghuan@amd.com> (Honglei Huang's
 message of "Thu, 3 Dec 2026 09:43:51 +0800")
References: <20261203014352.1792475-1-honghuan@amd.com>
 <20261203014352.1792475-5-honghuan@amd.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Fri, 04 Dec 2026 12:51:48 +0000
Message-ID: <87ik19xl7f.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x335.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Honglei Huang <honghuan@amd.com> writes:

> Add VIRTIO_GPU_F_BLOB_READONLY and VIRTIO_GPU_BLOB_FLAG_USE_READONLY
> to the imported virtio-gpu header.
>
> The kernel series adding them is not merged yet:
> https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/

This should be merged with 1/5 I think.

>
> Signed-off-by: Honglei Huang <honghuan@amd.com>
> ---
>  include/standard-headers/linux/virtio_gpu.h | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/include/standard-headers/linux/virtio_gpu.h b/include/standa=
rd-headers/linux/virtio_gpu.h
> index 976bd225875..95819d4a24c 100644
> --- a/include/standard-headers/linux/virtio_gpu.h
> +++ b/include/standard-headers/linux/virtio_gpu.h
> @@ -72,6 +72,10 @@
>   * must be aligned to that value.
>   */
>  #define VIRTIO_GPU_F_BLOB_ALIGNMENT      5
> +/*
> + * VIRTIO_GPU_BLOB_FLAG_USE_READONLY
> + */
> +#define VIRTIO_GPU_F_BLOB_READONLY       6
>=20=20
>  enum virtio_gpu_ctrl_type {
>  	VIRTIO_GPU_UNDEFINED =3D 0,
> @@ -415,6 +419,7 @@ struct virtio_gpu_resource_create_blob {
>  #define VIRTIO_GPU_BLOB_FLAG_USE_MAPPABLE     0x0001
>  #define VIRTIO_GPU_BLOB_FLAG_USE_SHAREABLE    0x0002
>  #define VIRTIO_GPU_BLOB_FLAG_USE_CROSS_DEVICE 0x0004
> +#define VIRTIO_GPU_BLOB_FLAG_USE_READONLY     0x0008
>  	/* zero is invalid blob mem */
>  	uint32_t blob_mem;
>  	uint32_t blob_flags;

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


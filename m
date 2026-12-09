Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F98606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQn6HSod
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbCjv-0007XV-Nz; Wed, 09 Dec 2026 03:09:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xbCjo-0007XI-43
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:09:20 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xbCjl-0005Z8-2P
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:09:18 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-386c336eab8so1877929eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 00:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796803755; cv=none;
 d=google.com; s=arc-20260327;
 b=h7YxxK5Fk0smrEVqjqS0wn/EcSZ8uUEVDCNfw01Du6nT5A8LYB86GLzqteOnwuu5hG
 3edoCR5HrNUMU568AxI/xiIaY0ntT47oQoltRrKvlHmZOdNY39Mzl8Guu2MXRnLsi+xh
 CqekUunAV6uFBxsnVQcsdvvgZ/iBfKz98QHJvsUyhsOCyZBfAFzuXadBqW0oedASmako
 RgZZH4r5oaYDZOSUEsLM61rwA9iZ5w7N8KLOU4wdpz0esuv3bBtoeBbVYsMj9uDpNJfp
 LLMNjq3dX7DRwHO6HNnshjkC5Oy6WoDVahIjhjQwGpC+4hpaujrFISEdLzj7XibT/wfK
 veRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=tTx5o360JODZL2YQ9GwE/xhI3LwBERHlxbct7LVtzVA=;
 fh=vcYBPYUdsitfm9olQ7dzXcsnj4Uu4M6cMO26inOlDb0=;
 b=rNq06F5aIYQ9L+JiUq71qZPuzLXUVQH9xXuu0zeyWWDVA26d0YC+Wy9184EeGzWc7X
 tw6QRmbXEzMpLP6QiXJKE8+nIBjo0RpjyvP1PBOTd5imJ6Jxh5Ew4Mzg3or0XY5siJxY
 +wPxwo4LvQ1/1A7bgaNW4yW2FtP6ppiKqGDIRd3aHGrLToIxIa7h/x9F4zXa2P6tO0MK
 qvcCV6i1VrYJ9X6IsS4jv7CPYa2aRwZT9hA3U5IVuqieB/CEGvZl1f6oqKSQ3ABKCOc6
 GzMmbhPNsDhYFYK0nStI8/PgSZ6boojt+yP6WAc7T/evSMYM3kDZhDOh93wTZRxhUPuN
 R4RQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796803755; x=1797408555; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tTx5o360JODZL2YQ9GwE/xhI3LwBERHlxbct7LVtzVA=;
 b=GQn6HSodWDBHrjoRF9m6Pl7BEetgO/MK+eb5zFUU/u35dXUZkHwTTw/Wm6YjzDIsq1
 6/C+lYbFlZMy5GLS5Clw1fNImsiImIg8iXzBt6R1JMCbJxzGDUdvWL5CPidrfU/bFYBk
 6TU3We5nReSLeW5w28cjyjnX1HPd7nx39uE47iQoXdkVquBE9xamE9io43YRcG/WG++d
 tXo6gNXJZbKmBsKzQ0GGJFgcZNP4D0V59XY5PXiu+Z6FvzKRylLjR45lbPd8wpaAk92X
 nHeEtIugMYsB8QbBR8POprtM/6wrBAPoO2cWGNN5Xi6s/q4qNHFBDeWVJVYKQ26x6LmU
 X+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796803755; x=1797408555;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tTx5o360JODZL2YQ9GwE/xhI3LwBERHlxbct7LVtzVA=;
 b=lbEicgn3yQTDXx3Zzt63V1M179yEMpCbrT5iMGOjBBiAwOVFKdMpkQ51n5cYIBFoXr
 0cXBXbFhMO5NZKg09eNxhSO8U7tVkBjamf7e9pKJgpmovFUPZp/8kahDzMI/95u+mOKL
 B+VschJAheFQ6S/wbX3acbpo7gdwLawlKl8pB0vgQMMP4OehEnnYcmnsq0btuIMLJ/Js
 gThaM3R/i4NhZE9zwYutLtYDjt+uHK2vte4uMDoQcTo0fIVs/dWk4rK8joIfcR82GFy+
 YM0oa+SwfA+6yOSleXpSge2EOJ/BLpc250o/Vxu8jj56tqDsixIF0y1zUxWDuqbS/oyA
 mDvw==
X-Forwarded-Encrypted: i=1;
 AL+hErHXa8XDtH0gj5ZkH/YrBNK2SK5g6is3suguBksrPJr0W3ByKCvG/NNvKcmkxpqLjHB6sBqEy35lHsA/@nongnu.org
X-Gm-Message-State: AB4q+uHniBTnxJf6hwjqnDHKIMCTe7WaRP46rkfHFM1Qku3NQaM+b4hR
 +gcyPTkEYrMSg/ENkIjU4nZyzM6v+F15bAcZj9sQKNGuJkaCP3FMomtSNa8BjdHB5Y5UQVnWev/
 SIKWc6qmvxbHzHaLMfm5NFBRF9RwHEe4=
X-Gm-Gg: AZFdTZfzx3l1vXuufnqq7qhR4CuH6VzEDEpmRVeCSPUJ13uKk2jCLXqEi0I5djKuWMK
 hrUq9zAjT7Q0caEPEPsVsKkXJdaQlWWl2bkxSKYlqAW6tc8nuBAwPIDxpIQM3MxxBSCHiuUpeUj
 1vNhH/PTt9gj/EJ+dqOit2P/Qc0NFAsTfhhUkHhfFTZACswBkxEWeRbuyoLsRUx3xVOniV8yafT
 Bst8XlVtkb6RkXl1XvSLv4L4SaKQEzDybAxjoihz4pk/IotwGMQwsTgxdc1KY5tcfNpTvZXrWXh
 NehiAYbB83OmYvShzrqg4jj51bInZCxn6bgLqDwmK7BW2+m7VyJj498aeweFe3jNf4FMTytwoPe
 j9tAjDq7WEH94sfwepndBMcSJkGEfuWAjHWOSr/MnBQgUr14Hl/bDZd7AU8RNEHHXSBCjPei8yl
 CFZ0jnKSszA96kNA==
X-Received: by 2002:a05:7301:1889:b0:386:9ff1:7f7d with SMTP id
 5a478bee46e88-389bc330378mr1821222eec.4.1796803755034; Wed, 09 Dec 2026
 00:09:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
In-Reply-To: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@gmail.com>
Date: Wed, 9 Dec 2026 12:09:02 +0400
X-Gm-Features: Aa3M54o5r8Zv9kQQWyi34zD-uReVXWn-gU7w56mudFCVr4_TX4kNwpM4DD6hQ1s
Message-ID: <CAJ+F1C+zdTus-5K_JPvbAqN9KSKLrdi52__YprmYmDg07FfKYw@mail.gmail.com>
Subject: Re: [PATCH RFC 0/2] virtio-gpu: Support DRM native contexts without
 EGL
To: Deepika Singh <deepika.singh@oss.qualcomm.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 bkumar@qti.qualcomm.com, chennak@qti.qualcomm.com, qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x132f.google.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi


On Tue, Dec 8, 2026 at 8:54=E2=80=AFPM Deepika Singh
<deepika.singh@oss.qualcomm.com> wrote:
>
> Hi all,
>
> This RFC is motivated by the ongoing upstream development of the
> Qualcomm DSP Accelerator (QDA) DRM accel driver:
>
> https://lore.kernel.org/all/20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.co=
m/
>
> The goal is to enable QDA virtualization through virtio-gpu DRM
> native contexts, allowing guest workloads to access the host DSP
> accelerator.
>
> Since QDA uses the DRM accel subsystem, this approach explores
> reusing virtio-gpu DRM native contexts (VIRTIO_GPU_CAPSET_DRM)
> with a QDA-specific backend in virglrenderer, leveraging the
> existing virtio-gpu, QEMU and virglrenderer infrastructure
> rather than introducing a new virtio device.
>
> QDA is a non-graphics accelerator with no GPU render node or
> dependency on GL/EGL. It is expected to operate on hosts without
> an EGL display. However, the current virtio-gpu initialization
> path has an implicit EGL dependency that prevents DRM native
> contexts from initializing in such environments.
>
> This series addresses these dependencies:
>
>   1. Enables async-fence callbacks independently of EGL and
>      skips initialization of the unused VirGL OpenGL backend
>      when no EGL display is available, allowing the DRM
>      native-context backend to initialize independently.

We shoud rather have an option to explicitly disable virgl renderer &
egl callback, rather than relying on the global.

>
>   2. Relaxes the virtio-gpu-gl device realization requirement
>      to allow DRM native contexts without an EGL display.
>
> The existing EGL-enabled initialization path is preserved.
>
> This RFC seeks feedback on supporting EGL-less DRM native
> contexts through the existing virtio-gpu-gl infrastructure
> as a foundation for QDA virtualization.

This support still requires an opengl display, I suppose



>
> Thanks,
> Deepika
>
> Deepika Singh (2):
>   virtio-gpu: Allow DRM native contexts without EGL
>   virtio-gpu: Allow DRM native contexts without GL display
>
>  hw/display/virtio-gpu-gl.c    |  5 ++++-
>  hw/display/virtio-gpu-virgl.c | 36 ++++++++++++++++++++----------------
>  2 files changed, 24 insertions(+), 17 deletions(-)
>
> base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
>


--
Marc-Andr=C3=A9 Lureau


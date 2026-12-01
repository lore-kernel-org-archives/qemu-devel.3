Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7DE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOD2rr/F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFEg-0005qW-7q; Mon, 30 Nov 2026 23:12:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFEd-0005oF-In
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:12:55 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFEa-0004cm-V1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:12:54 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67921b515a7so11518410d50.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:12:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098371; cv=none;
 d=google.com; s=arc-20260327;
 b=T3Az6hsvvQy2i+r4BtrOJd5B5TOzXjUl7r2upJOIDQyqc0EO2wqicfVXzd8JUvMZq9
 SFZ8Iuns0NipDa3aCuxr25XmAp1W2m8RYtWAKmleCbth7c5AJgpNqMF+ETmecKR5S/5N
 6F4o1DXETkx3bVnJb3h5d/mUF/IigpUBOfFAUKSeJ7rN1Is/wISvt6o0urqWgWDCnnm1
 3KZFhOrvapyDH3IZ4b/S43Y6DYH0lBre9SVhFwKzu04VCfVbvipGH/fgKl+IbIwBEeCD
 BAYAcpo4PVzUCD5VAMquaJEx6dRYKBng0zzBmuap5VNXXNVQ1cJ4D6y/3i5fw687FIiF
 FypQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=qs+KV5MdCftkm885co+wMwegi5UdRwK4m302hEPfpGY=;
 fh=35kIKQrXWgmCWdQfnj/oFiCVSORbAs1wgvDjRKekzR4=;
 b=nFIHuGV/UMvcIYhCjyoSBmPr+rKtmd0RQrRRQ+bAPdHX/OoNII5972JKwhJPol5Y7A
 +6nU04DEqPth6+kWQuWolJK6t5hQIREratJVlOSuNROqqxQBSk6PSYEIkb3pPHHVL9+R
 SJu3awhfSM7HVOqMLAnilgYvZD4d7FAOfCQ9pFJ7loVPzZk3tb5aF8atdAc9i/tYwisn
 fK7YXVug20aNdn8ByLpvi81jCD7e+ygfjcxi9u9wFaEZSozQScXKiWF3j7PET/zQLE47
 m6aj/Zn97F1g4/q37qQ2+MtVfpYAuwyZb8X7qeEw6eKIULbLOdTdmGR5Aw4Ei27ZRQr9
 PU4A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796098371; x=1796703171; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qs+KV5MdCftkm885co+wMwegi5UdRwK4m302hEPfpGY=;
 b=oOD2rr/FBRa8JYAoh1VSy0UVllNf8V0lvolr5fOrZ8CJwPJq1NVjkdgyTVEmM5cDK4
 oayflxd6I6DkDVON2M2QrpTKAORBVTqZHoCp/8wVuONHaG8QI9mu7/RJ7iSqn9MkYctw
 Gm4Vg5CmOsgHq/UTg9mkkFhtyh24ALHXJVQRN/x5ZiDWPTVMs0C9+6GoLDMC5uHXKIdO
 zP7Ri/OJhuhcCd3lnOOHixcuucRZwpMBe5lu3duEauYW4hXbaGwTP2jIOcKK9aMbVmEG
 CSX5Gp+vlW0JY7d3eTYNuAuRvlBxH3QptHtSUUBsbi94C6l9J9YM9nhZ8qUdDhuNQ9tE
 vywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796098371; x=1796703171;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qs+KV5MdCftkm885co+wMwegi5UdRwK4m302hEPfpGY=;
 b=AMD/4dRwzpF0dl0M975DsJLViwdDbvVaPjCX39QB1fYTj/RdtWxsnoZHMcSmIygmKB
 UYkbZi27fE4A6XW+tkwLc8G1vwGRCiK8tdvGZfUxl94ResZ9u4MLzNH4R4z0Talo1+zN
 hPbsaTtNxiel0+/SpfKJtWoxGGC++HAfu83ArOtJ6PhpBwK0v5sesvBVmpCixnsagyfc
 hWzC/SMdSvbuz7q0E80UEyWZ8aZo32ro6/gmGWtOi1cgDh1MCuzuhKBxnreBWUcly8Rr
 KG6YEcNbrNPgX5WsoPH1SR+vcT4xEmrkYs5O/yC3r6af3twRcdWVVw8ehcGANWQpU6ii
 2Emg==
X-Gm-Message-State: APuU4Z8BFLAqwgX4U7hP895jBlUW2/J8pyobYwrXTxtJGfdNsbSpOUrk
 TO7EvilvqZsyYOjNlSLfNy+wKmAh9qBtV0k8WshLl3wb6A6DFaB39ytUWVQqbRhaP4EMEm7+maw
 bVxKR8sf3woNiTw+1GH2Q04UQHbPpEdo=
X-Gm-Gg: AZFdTZeTUItrC02c+nELmhyZ4EELg97It2lKZbZTwZv+tiaJl48IV80MSE7ip66MfHT
 gwDM0h4Z6U1cr0UtQnLVNE2RmuInXsFDDMgW5MUQ4bL3o1IBd48I1yuPCQi+wBJeMYASGsHHfva
 +j64oaLUVWSHUn2/5PCMVuPpuP8A/a5p6IWQVDqoiS5pWQ12rcqPTbg7liWPs1zdVakCAB+o2hl
 xPecl2EVHtXkYpDIaBO+Vflfx/69erlBkrTGzbTZChGW0giip4HMlDrlQJCFPYgekKY7WJa7zBE
 YilNDkPg9Mkd7KwH5J8JkvMN6rkpDmGXb2d7njer7ykg3SyhtWmPTwohJWC1c+zxlNNo6RiKh2R
 9cOkR8FO8El8vepqSc7duj8VzRxY8O33uL/VX+DjTHordMJ0JiQ34r+2Ys6HMHPBtQDI=
X-Received: by 2002:a05:690e:1385:b0:67d:d80e:bc4 with SMTP id
 956f58d0204a3-67df43cf82dmr16654454d50.20.1796098371378; Mon, 30 Nov 2026
 20:12:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
 <20261130-vfio-resettable-v1-3-e98306f1a06a@gmail.com>
In-Reply-To: <20261130-vfio-resettable-v1-3-e98306f1a06a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:12:41 +0800
X-Gm-Features: Aa3M54oxC3PXDaXTzkXsh-fKwNFjZnGI_gmEm8FrK000TsmuK408KM5Y5fxnhNY
Message-ID: <CAEUhbmXZb+zwMv4b_xHYx-D9+0iCCDVN9-VXEVvO0yw4dcEDHg@mail.gmail.com>
Subject: Re: [PATCH 3/3] hw/vfio/pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alex Williamson <alex@shazbot.org>, 
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, 
 Tony Krowiak <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>,
 qemu-s390x@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_VFIO_PCI_DEVICE and TYPE_PCI_DEVICE do not implement a parent
> reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/vfio/pci.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A57606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbNfbspR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzeJ-0004Zn-1z; Mon, 30 Nov 2026 06:34:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzeE-0004Yf-8E
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:34:21 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzeB-0004Jl-5z
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:34:17 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso87095657b3.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796038454; cv=none;
 d=google.com; s=arc-20260327;
 b=sR53887O5bJxhLW76jO5jOc6FMsDhxDS7obukGnIEwftM3/WMuvDccc7AXifV+otZF
 iL2jy28/7yCB0Q7XzqYyluDwTLpxas1UqSLn4trHv9XR7T1ZTvtlzvoJdXNsxeGa1T+S
 e6jIvv79pfqmiBS1yxkfT5pN9+AioJIOri+6Emfmn1q1RhgxegXKtnTZWJD6BTL0g0ks
 LZYflVHUL28L9zEJj93IXFfn0FBX7uVrjwzcG6QWDwcnhdsQy99tzF/cTvwFy9g9ajaR
 OGS1UWw3hjgF33pJiuVbCQS4GfauiVczF7SzpBRq7RXjT26n897NQNapP00UuL2GQt0j
 E+HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
 fh=WdwIdZuL9wl2milo4zakGCbST8DaKDVEBH7P+5LLADs=;
 b=Jmuda2W1r1hc71Ho8ZlXL7MleUP6Dy7yourqqge/pE3vtmzUPNS7XFe8MshXCysv22
 QdMtxQeAvvhUOjanfemYrFAPqrW7HyMy8dxrJMCzPoWsb0z6Nxefi7O3iAcAed6dABhl
 q4CaLmgmvHkzdUsrk+P2gNRkgSBCW8MNKAZnOGlsqgxPx5j/M9U8hl/mRCUzSdqYP1fl
 /Ckg4uRWwPUiVCgy3ifjnZ+RL8rEWa3EeQ6lqyu747RFeKhl2iCxf/32z7Khco8xMgdJ
 kwye4K/HrqHKrULfecL4oGycxAVsdERcSgyQlq2JsWiGMRMtwarJ/+ZHWgzZICTY96Le
 4EhA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038454; x=1796643254; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
 b=xbNfbspRd4rPwYI9YNj++hkl5tSMN3Fao0gHr/Q98D5cMNIsMvbYlg0r+l0BVSIFgF
 1EExKlUIoYhNoCsNTWqXlIPpa0SI/hAriPy7MddFIUHX45RF5rbP6MmfGuV+in6f0spy
 Im0n60gtDF5CzTkEQGTIAQ9YUgTtu0KqOmi3ZwSVDELZJ3pPvowEJT0myWEaJbhxm+nz
 oeOxxneaIIBgmEvfOAIhu2ly4xzWyHlwXr55HwV2kv87zVKykWjRI+ZXdXDws9Ltdnk7
 2SI5H6jvtnZ4C1vdD2Yu8+YgcMD8G4XOmNdT/O3nEQ6o05tM0DaMF7ai310RL694NLnA
 EuVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038454; x=1796643254;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
 b=bwRjGRXPkwjv9rNlSTZDqzVPQA6Cx22PVgFfQxSYPji3/TQ/e8zZrVPEX0CLsjA2NO
 U/F/wJX5+bkDsrtURkP6Hkh5hXLvF7Q/an6uOzN0nbWp1o7wPLHviuAnsUgeUpAT0bYg
 L2Z+XyulINmIpksFXfyg6Wy98iGxz89E+fgQoU3ZMdwlm+wJdw38WO+B5b5vKnDoeyEi
 MAsp5LEehqJKls3O8FMYZUYN+3yaQYOn2ZRL3cbO1E1/PWyG+DLR6Hm4f3fsXohOi5w5
 8aUcgbEq3KifVqhE1S6n0rTIk/hXq1LEykuHB8n94D3ACS3ZdcgIpSKjYTx41qbfD94V
 0sJw==
X-Gm-Message-State: APuU4Z/oaNbcCEjZXuRxmG6KJp1RcfJuweMrxf5ec2+4X1rAoRbYlw5m
 jPnV+mDwOJytswlQyDFC7xzLYRgiNn3ywVxK7x7H7RqLtV96yLU7UDWOBl+IqTGJ+IWqrIvCt2w
 u8XdNSCpY0DdqGlMbnrWTtqdPGFaBj8E=
X-Gm-Gg: AZFdTZd7KpY3Uax6ejClQN6vlbwZ+l4VruUHaPJnPf/ettTZ4zNFlRMhLApCpwQ/kIv
 0it9WYCQxWukdjv3ld5wu1YxUbnI3MnwWl3UwiiGm/Lxm4Lxl+9fhwE58f6MXuzyyzuHsba8Ccq
 bViTu8Gd5obyElHrxKlyWPv3OqqRtqD6FTw25Mbs8/7WJTnMHWB2Vs6TQXi589qRVbjW0r3OsJp
 LY0tTd2h0wSTQp0Od4yHMHDff6iInQ0ijKT3bHUNWwI/kIv1gFpGPjqItVzg3b/szWUOMKR8Rt5
 oCRNlj/mOJaeeUdqLEtmCt5YlefUflugWmsbhGWSKoSbZkLV5+158SNHboTT9SO/nUaEmIkdxbd
 hbxA/Od0kuQkfrx7Bt80oGi5ChOihlpuRi0KEypyoggYmOnrdxwYUxueb/tCA7Hh+p8U=
X-Received: by 2002:a05:690c:e17:b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b52049683emr139037267b3.24.1796038453848; Mon, 30 Nov 2026
 03:34:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 19:34:00 +0800
X-Gm-Features: Aa3M54oZDPUpqMM1f5a8_SXFG6aO9GYhZNPYXXv-OWWJxvD7EBaKtgncWfUjbEw
Message-ID: <CAEUhbmWi7E2oWcAVZQVgoqs+en0pewu30iakp3udVe8aYaVgbw@mail.gmail.com>
Subject: Re: [PATCH v2 02/20] hw/char/dw8250: expose the baudbase property
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
 kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1132.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> The RK3588 SoC clocks its UARTs at 24 MHz, so the embedded serial
> device needs a matching baud base to calculate the guest baud rate
> correctly. Alias the serial-mm baudbase property on the DW8250 device
> so that the SoC model can set it.
>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c | 2 ++
>  1 file changed, 2 insertions(+)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


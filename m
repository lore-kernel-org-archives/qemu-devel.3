Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF89606A698
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlPcTbgZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHg7-00032K-3z; Tue, 01 Dec 2026 01:49:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHg0-0002yW-An
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:49:20 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHfy-0007sA-Lq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:49:19 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso11229660d50.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:49:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107757; cv=none;
 d=google.com; s=arc-20260327;
 b=BttK37i8AO+jOofDtPwT0/q6h4RmXy8McBgHZi6VDnP89Yfp6/7shapeXsuo1mA7Nc
 5APKDpCIpn4agO4aU4DA0b0CRFb3QpH1im972vfN3sXr+jXTzuxvj3oQOGyMx0VzxFpJ
 ZygmSqc6FG5wl44jz3tVUrwLmSdauKilGfY8f7FKgAJWH041XhuPxUR2ygdVf4ODXJ1H
 p1pCXXG/9kvaJBVxVblJ6nKxSw9fG9Ym8LXDng3+vAE7Xs+9/DtCQDsajI/FSHJ4i3qi
 2kk1dyUHZuNYNvUb3kCKHMjQISyidEOPGuPd9TWPZ7bTbMI3tFfUxiM399eTqxvIhDgC
 eyHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Uz8Z5W2wm9GDYM5fY9eRhhnWA6C6tyh/M0Ar348oQcg=;
 fh=tJpRG1/HUqnTWhLiPJfR6yR8zNwm5TsoCmbS9lhin5M=;
 b=Q+ZEDW2fnGMm4eM1P84DKDtVPWFERXl4sEhOsLPhm0xRzda+cNCFMch11ZQ3WifDNE
 IuTbHfb4iuedPh+wtTTGUkW49lk1E1oyqDQCU0Zj4JZhWauD8F4wtYsm7pNmJp6Hj4U1
 05EZ56d6qIjWi4E9KIPgA5M+OkarZRMQzWP0+BYt4HRkuLzUaOikM5N43sZA4WnEzq/9
 WQJy8cXKGRvymew7ppXMNeX2fNDxqpX90UN+GW8gDJGyIj1+Ofdyr4lCKQ9RJJEwu8P6
 5tS/XLNlxtxw+5sGmXaJS4UU08ndMp7Pxh5cdTMopfZKVPSsqZLsHzsTlRKu+Zg2n1mJ
 cqtw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107757; x=1796712557; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Uz8Z5W2wm9GDYM5fY9eRhhnWA6C6tyh/M0Ar348oQcg=;
 b=AlPcTbgZMZjm84ZpayNv5MfsJbBSQ2ZpqG4egU8pWqptJBtStdqiUtIO/uxmpHH6sG
 NgPaaOuBLMjp97vAjBBS2QFiBcAn3f/CxVv8Kol9HQ8i2o6bmRQTsC9sVj2SawwJDYeB
 cAo9f5B7TfJlPbiPdtn0fZ9W489WIPgg55cvP/IxDEzyblGJ5tGwm0WE7o0eT/Oqxvjn
 MNtjW/508SSJlpykT/yCKtpK7poisXWFJ4c/Ukp6kjQHC/9wJOJddkvpuWWCvj9XO84+
 wJUkDlvxxPfPFwPAcvLVsb8+5cQec3JL2OG449Yn4yT+T3SIR9SPQn6rDyyFfHJJ1JDT
 yhMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107757; x=1796712557;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Uz8Z5W2wm9GDYM5fY9eRhhnWA6C6tyh/M0Ar348oQcg=;
 b=R1xG/juRc3RSObrchyZvfxUFqchCQUyDb+RzgD3ELOEThQesoJd34cMh8MbMUFgyWX
 7AvGF0oHznNnlI0WGiUUqNZ1XDGV8v3uqG94X3tV879gmY8So+lvFDfi71YZR1fwUEbr
 FvGPQ6w7w5dwJu174amMyXedxpx+D1iDWPRVumdiZeuDkH3+d5QYC6W8Sd4XnPvMiBe1
 HMAfbv9Ey/sCo2HfqXHc6IBcflR53l3Wx62mZZH4gzJLtBMMq7z85t/XZ7iXMQGRZ6lC
 D7joFXmIX97NX3jjVsMsrKS2kIjAZCA44lCSYyzlMqGiY3+Xl2xw6UE+l7MiZJT2uWK4
 Bt8Q==
X-Gm-Message-State: APuU4Z9THJR+23FihUfy0QZViQXyHlQSEM0PCIvpu+a7Z4C2WdMQBRp1
 mpsvE7AIOqSQ/Fdt1dkXWB+1ArheGRBgNafKSVHyDAsA1LiepHP7WcFIsdw2W6InGs1t4brdN8m
 fplCaqNpwOfGb7/1zPbPAqTkioxc2YAg=
X-Gm-Gg: AZFdTZcoCnVlbRRGunX+xatcs5w2x0LIPB3rJBBLqkIVoik5rgERAwkL/Zn+GJL80mE
 CZt60JmvcC8OmBKr1mgt1lVIJY5IKCytrEleKxCOMfzTePE/R3OAyolQx6kdbxer3Ga0AV3MA3w
 P1tqDJVbb90R+kld9G+zcfdmqoBZkLIPXmcRmWbhD/VL8VqCOUV/UHH60VxLwGGcX7WMZRIskkY
 EuqMLvT9EzIeIDYXZiVDlS1gho1smPNRIDK0YdcTo/iHEM1jhY8DstdMM5YjL6JEXP9CSh3KhDP
 qH/ejYOb38WUPyJBB8gtmTjxwDEGWLAGow7Ra2bpO7AXFDGP32eSebozLdgWub7rKkL/8wupyiI
 5ySZlYwIEoDtDJFP+K1W0lAGJzFf9MErDdWGTRsgsHxZ/Cv6KE3Mcu/3pDmmBYbAvOcJ8+Jg=
X-Received: by 2002:a05:690e:14c8:b0:67c:ace:30f0 with SMTP id
 956f58d0204a3-67df4450184mr13470596d50.40.1796107757218; Mon, 30 Nov 2026
 22:49:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
 <20261130-block-resettable-v1-1-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-1-4abdcf28df01@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:49:05 +0800
X-Gm-Features: Aa3M54peGaulUAhVK4sz6Nc3B8trbyqqwjWbQ_YBn2T6R9bAVXONEJVvRzKUpUs
Message-ID: <CAEUhbmV1HfrD3r=ZCkUjvC0vctuAhcQ3NmJRk7PbgcFMnnB7=w@mail.gmail.com>
Subject: Re: [PATCH 1/6] hw/block/fdc-isa: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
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

On Mon, Nov 30, 2026 at 12:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_ISA_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/block/fdc-isa.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


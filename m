Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B3B6073523
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hOt6Ii0H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfiNm-0007Ao-KL; Mon, 21 Dec 2026 13:45:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfiNi-000770-LT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 13:45:10 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfiNd-0007tH-5Y
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 13:45:09 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b8e3244f6cso292437b3.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 10:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797878704; x=1798483504; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Su6mTEcc5eean3mjpNgslg4o7+AV3h/BbpDZO0ZUHTU=;
 b=hOt6Ii0HGkc+QtFQXKLosxv/RQmHMYW4fC7C5p6NCsbLWfIBIUGokNHWMMgauNsluF
 VIvTB3KsvlAFgDMHG6yqlHAPTqvHcBtejB7qZ7iFo4xdRMv+TPhthfbx6U4qyecPbePe
 qPu/gL9qPKxgAErQJCfgJSZmrPPHR/dHKibxCKvUTnpBY3auhwpTGsxN+Hx673jQOAV6
 THK/yHBHxD7/gsoBZB579jNXqvjALZ+dMYSWAl3QDJbxK3Av3w+62SJYFwc7tYD4mciE
 t8EOuWzxsgn2g85HMQdTgNX1G3QqNwWXKySQL5VtnptyoWdrT+NIaGBWDkNc3JV1db2U
 +LFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878704; x=1798483504;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Su6mTEcc5eean3mjpNgslg4o7+AV3h/BbpDZO0ZUHTU=;
 b=qilrOvzLW+uq5QNNNwcEYUBrva6H4Nt5GzhnKBaVQ39vb3Pi6jsCqxxooeB3H8/E7U
 EA1izKSMjfN4FhCsy3BpLwphsXBKlhJsFwVSA6BZF6mFBXPiLmEBTuQtn+au40A8ubnT
 /DRfmjg8lYKxD7sFpHyYnFerhJOdeU1dboLWlIboA5s6WG4Q1gq9yuq9O9f3ZZWoEd9m
 U3sfFq6f0UXdC6bF/yMpPJ026ncsdbPuGM+3jozDlbohfXBeQyRGgQ3kJi/yA1WGSjkT
 psRiIdf1KRWXwUpVdFL21xKXq1cPWYxT0M+HShL6pNIjICWOUDHaiilDYBaNQvMd3U6O
 Ep7Q==
X-Gm-Message-State: AB4q+uGAey41rfyfG5B34TK7cjfEdEoIkfFBY3Nokt6It8apxSSD9usb
 mwM0+sRwwleS7zpVMcAdIlf4NXZIOBFgdGEC0wLpECKd3j3a2SB7f2ucgBsJmeDmhHM=
X-Gm-Gg: AZFdTZf6UKoOc8I3ZrjwSPf8pyV3L4VKcNK19vG4Kg/uaQd6qtF+YC2NFv/TkIsTcyz
 4eNETQbR9kqY0UBcMSpiXm836s3b10fHPQ2uuG0+tONw6uNNtElMpYC1L5gMtkJb29etnpSw5tT
 arbgBOaPYKdOMOpO2l1YDIFoV+92VN82Cd++iZgdW/StpIhHZ68qYPE2GTSziLEYGMwWrBUX8Jx
 Sg6mHoap6utBUE4kY13wtGXRMu7Z7qs++14t0RCe/Ok3foTaW2LFB7j7yL9/4JqCRwPMk4i0f8/
 avbhQKIwfgHVTD9I+NwoH1+dpux2SQe0R5VM1T2ALNSd2jtjBecy7J1Nr5v5qgS01Sh1t7XJEAE
 aYgUF9tPWo7jEBTRCD4lX7PmhoxO1YbZ1Q/+hpzCNngbKcOOhvdiZ67czI4TpxPJvH5zv37dkZC
 yvqgWV1B8/UXMMIatrcwQMBba5dEYI9BcjtXtp5FZmbLtHzgCzrMbT5rffmpwb3Y7aex57u9siH
 EKEpnBdYj4mTBV0lxwSouRJRfywXn8VIf6YhyP3/48Oxj/ZZT4E9H1mO1dv8gzv5pywErNErHJY
 n7fng9eDMGJF8qxQhuE9yv44asoekAGR3eE3yWvOUnlh7wqdnuix5v1IxULhTKQpQ/XfUlbpssh
 SfUoX4dtzZy4kQUO1UoubO42QJezJaPc=
X-Received: by 2002:a05:690c:e147:20b0:8b7:ad38:3445 with SMTP id
 00721157ae682-8b8e4d9a28emr19817727b3.18.1797878704155; 
 Mon, 21 Dec 2026 10:45:04 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:2edd:6d24:e1e2:db5a])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b900c2d90bsm16127277b3.13.2026.12.21.10.45.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:45:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND 4/4] tests/functional: Test Linux boot on MusePi Pro
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Chunyao Li <2799485837@qq.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com, 
 alistair.francis@wdc.com, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>
In-Reply-To: <tencent_1874099060603AF81A9DB84D8651DB06520A@qq.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_1874099060603AF81A9DB84D8651DB06520A@qq.com>
Date: Mon, 21 Dec 2026 12:44:50 -0600
Message-Id: <179787869017.2639237.1455648065122353160.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112d.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:15:30 +0800, Chunyao Li <2799485837@qq.com> wrote:
> diff --git a/tests/functional/riscv64/test_spacemit_k1.py b/tests/functional/riscv64/test_spacemit_k1.py
> new file mode 100644
> index 0000000000..02f7bc7f26
> --- /dev/null
> +++ b/tests/functional/riscv64/test_spacemit_k1.py
> @@ -0,0 +1,58 @@
> [ ... skip 16 lines ... ]
> +    """Test the QEMU-configured vendor firmware and Linux boot path."""
> +
> +    ASSET_IMAGES = Asset(
> +        'https://github.com/processmission/qemu-machine-images/releases/'
> +        'download/v1.3.0/riscv64-musepi-pro-v1.3.0.tar.zst',
> +        '08e0aa5b3837370b328dfa44e32f4ad7f34eba9a5c18d311896de8c8f57a6348')

Will it be possible to use unmodified upstream builds (from tuxboot, like other
QEMU tests do) of the kernel/OpenSBI/dt/initramfs in the future?

> [ ... skip 17 lines ... ]
> +                         '-no-reboot')
> +        self.vm.set_console()
> +        self.vm.launch()
> +
> +        panic = 'Kernel panic - not syncing'
> +        for pattern in ('OpenSBI v1.3',

This seems like an old verion of OpenSBI? Do newer versions work on this machine?

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


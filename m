Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F609606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSEhBc5F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP7e-0000Aw-Nn; Tue, 01 Dec 2026 09:46:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP7W-00009a-4F
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:46:14 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP7T-0007sk-Fs
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:46:13 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b502b9b702so140876117b3.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136370; cv=none;
 d=google.com; s=arc-20260327;
 b=YGVthlxEPy16uLtUeYPLTqzHGZ1nCZlcERjngwEaZ6KVJnzQU7xmYT0tG3vOtMCgoa
 Kx1wbBZa3Oif+qYOP/JnMbbScDFadgJMwSBpFEP1RGnZ7MCeBbB2euAqa1+d0to6yzUt
 FRFsXWgvpA+nFTsUWIcisomG8ErbVfnHwuTc7zz+rGtpfY3D6sLCyX11zYoVpq9n8dY7
 0CUHu3hKcL3BQ2ult/F0IzxGfEqgbJyu1ZRKmt23CuxqV5RjeHDSIl/x5u5rMEYFxyq4
 UA15fP5LOGII5jZ9zywincRtnS/FMR7ej5g4Al89icEw7vAjibdurfx1lI1wJhaLkQgt
 Z3gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CzGUSBuhQm1Q+ZqANtOCqg0Evhve6vAzn2nVTrvk9cI=;
 fh=8apTfz6MKQH589c4b814jLpeqWYeb0HAa3dPU1WgWSE=;
 b=Jv5usdivYnAnXpIuUDQq3oj2ATXMjOFvVTYogp/eAkKbAJ4l0f9M6JUm6iEmPy9S2S
 dGCs0zv3WW13guVLBdr7Y+DZUXm5jcVRh6OrVJKpJ708HAi2CRcH8hJ9B9DJP9w+CEYi
 dxBu+Tyt5u+twe4HnVtQlZjQsapon7Oceqhbf+DNO7QTCKHP6/EUL1GAoKTnmM6n6LaI
 1h/N8zQK9L1dZN9EpoMPV0fD81hL5lkagIy6VyeRFSdCQaNYTJ/G6ErsnJIHzpU7TyRW
 nzNPkpDwbdZXrOH5Zv/+HJUiakuFxCdWSY0I+haWOP2rP8Faz3GrQwgACsroUShYeLGw
 F3/Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136370; x=1796741170; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CzGUSBuhQm1Q+ZqANtOCqg0Evhve6vAzn2nVTrvk9cI=;
 b=pSEhBc5F7D8voIR8BU+Gb6QwtQE+tx/BomVvSYLXHS4tNCZCUJFgB8uUAP7AZeO7tt
 aGiX3RAoguHxzJJBAKZ1v0PSqrvenTgzLCzLpzw/kKVu4g8EwWwl92nZX8gKaKUsFKpy
 RSkRqj0zwryYITIeNMjj74y/3S8NMHTF8oDafqfYGt9kmRZ8WDscwZYZCVuhN1gKdYDm
 BO7SiYoaLOcT72x9a062M+mwF3trRh++XShL7ZNb3qtkpzwU3dtMs85iJXdf7412gJSK
 2gi4mWm4IEVFyXrUIRnowNhgv5rDlUsQ3Dy61SJAM0FlYZSzCjHtnhb88psHF7sL8vsZ
 rZqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136370; x=1796741170;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CzGUSBuhQm1Q+ZqANtOCqg0Evhve6vAzn2nVTrvk9cI=;
 b=iE5K391cZh2J0mZZ6yXnLHMXzjdf2i5luUN4XK2JSfR+G4WtubLtF5gKsjqzdSBs1B
 9mY+aDazdfAOmB/pPv35pSkkfI3G4UkXMCjab9/JDYVBjiWX6//3fo4nOeLEpRBV+WYS
 +XUu3mShpRwhuw4B0SZAlx9OHtEo7HfbsPsiC2a3z5DeGvAOcrHGIGker+VuxGeNlyBn
 r0pOJEV7zIVU4yez3SgSE8/5M9TymHtAfq4bksc43D7E33bTdU/j4jfb+6TOP+gkL+BT
 n/wm0EoqP5b6nuUa4eBssr3XzG8P3w1haDeRsEr2JnlajfRopCKdqhSB2OTvrCciFmfh
 89nw==
X-Gm-Message-State: APuU4Z/FSWof8SGxYEcejnw+2w2SQWyZL8cYH7Hss1DDyr+5SaaQFkdX
 O+y78xxOkh0YHqTPeHpMSlWevQaWidJEPTZBclFr+A114ANMGmEG5FjZHM70yR7cQ+8cVK3j5Bf
 xyV7A91sGXc3yraH3I9XVkKp1Amuf6vs=
X-Gm-Gg: AZFdTZeH6s6I+S0sD3gXfyrXDcldrWzpYrx9o3SSoCFSPDsTpvOGxikvqYZxC7QR0St
 HVIOqEIHO3FNbuyfn4ALUNPQPIfo0T2RFKmVqTZV/ZVpZ7BoCie7rCzGu8UV3evr6ul+ov3Mwfr
 n3FcnJzgkwuIdAV92gdVfq1tX9UZgQ7ODesY01hDCdObLW8dcHjVTqH6yDtzUKAVxNeKgcrw6Ut
 vVzEBd3VAUPnSCIN3fpTBAFOjkq3YI4EUab43UhT4swm39VmKM8ZALstQLt1ZhUK+STDld+Przl
 wPBEUp7RDtlG/PMK5U486gP8CZgllbSOesXcQDpSJZh8dSUiz1OfKEyuXfBpE/d0wPJKHSbxv1U
 /teD/oI4CDYDpUHMEqjv7ERlJ4PdjNrqB0jcfrmRslcF1yq19kGZFTIgcUCi2T5DZXzg=
X-Received: by 2002:a05:690e:440c:b0:67d:b5cd:d97b with SMTP id
 956f58d0204a3-67df442424fmr9714134d50.45.1796136369962; Tue, 01 Dec 2026
 06:46:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
 <20261130-hw-net-g-new-v1-2-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-2-8dfb4ed69875@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:45:59 +0800
X-Gm-Features: Aa3M54r0IK6cfQbime_qsiYzyysHRLL310ufbwgRs_bW3AU6fjskVeAKNYNZSsE
Message-ID: <CAEUhbmXfvDP+stoyRnxnLoWVJOqQNB++Kn2sZy3U=ZpBZsv-bA@mail.gmail.com>
Subject: Re: [PATCH 2/4] hw/net/rocker/rocker_fp: Use g_new0() instead of
 g_malloc0()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, Jason Wang <jasowangio@gmail.com>,
 Jiri Pirko <jiri@resnulli.us>, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112e.google.com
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

On Mon, Nov 30, 2026 at 4:56=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace g_malloc0(sizeof(*value)) with typed g_new0(RockerPort, 1).
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/net/rocker/rocker_fp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


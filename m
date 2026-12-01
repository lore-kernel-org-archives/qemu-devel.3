Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE0B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaQosITG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYP8X-0000wC-VQ; Tue, 01 Dec 2026 09:47:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP8V-0000s0-SF
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:47:16 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYP8U-0003rP-H5
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:47:15 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db8985419so1734664d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:47:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136433; cv=none;
 d=google.com; s=arc-20260327;
 b=qwF8dookfatz/SOs7uJyBX5bM7dGpudtDyvqK+ptxtdHNJs9hD/y4KNJfh+l3q/zv2
 L+s3ir2/Q71Aq3kN0Tsk040LxU+BIp+D3PBXsHqCHpMWcWQ3thurPsBbw2UYPJpuMoiu
 waGaX1lEvkz9MVOHauOPAgt79pAKYmdROgtfMaY4CxMH53wxCRC39rbLl4gYFW6Z7Il6
 zfeIltoCK3tq8ymjWvCt6Q6Erz8U5eDgsW+RQms7b5C1Ctp/+to0F6OF1QDthyTMkW8I
 epKkPdA5Ftrnnky37YHfs4Lir7DKlKwlZjD0PIfOh5KQIs3OWcTuwszk/KJD0z6to7Ra
 bRxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3SDVMr7Z1G/cG5rKEA+NPHPBibSUySVGcjlxrK0pyF8=;
 fh=8apTfz6MKQH589c4b814jLpeqWYeb0HAa3dPU1WgWSE=;
 b=rj9rQ4IHafUa0Da2+wiEAImHv0RgMR25mns/beNfQpoRm4dkNwBk435Co8yA2NoL7t
 6kU+40Oga2vp/OgAI5BpPOONhAZEhoBe82fd3B08NbcP2f7BdRlPloXKgIxazKnNt8Qm
 8iC3o/+h+YPR+GkYiPhbIvaljYzrQOiZYCN4vNyFICfnwSpFYJbEGmyuIvn4PaVxl49v
 ChHZk2BvMsUhQlk6BqVo+njzx9zUhZ0AoUBMzvGsabdWGhPoZkJMrErgvg9lJ3P9GG/J
 dfNv+7bWee/KQ+Fr8q/CrvoewLzd0iIR89fs4ggMDXuywAKjiWQMTAIhhE4mbVY32uXy
 9l2Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136433; x=1796741233; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3SDVMr7Z1G/cG5rKEA+NPHPBibSUySVGcjlxrK0pyF8=;
 b=TaQosITGLtML3OkwUSn8lo8qe/Dd2xcn9lvlz8iJ2ZkRGasnEM1K6QVvOqWveJ1GBS
 XeuWyBvVEwnuiT46U5LUiZLudccf1GAg83bAhVoikq/G0Kipx2UWQRPfGhTLlLJGUl7o
 NxcupJk2TBUDpmai55Wj0x/hZWLQf7H+LfwFV7nmiRCA3omAWXBMqLjbGopMsAubPjFs
 VPhl1KYxPlQQXTTda503N3TVVcwEQ8WvelWWJ94uWk8n90g/j6yM+2D4JWUWCK/CAqfe
 CRyoqGnxVkOqoQiiT+P6SY1sP5ka+La0lPTco7IGbN3tJzdEdAxFnOwrl4IWmx0gxpDs
 av5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136433; x=1796741233;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3SDVMr7Z1G/cG5rKEA+NPHPBibSUySVGcjlxrK0pyF8=;
 b=wVxlJsPt0AYdZklgLZPTGpDHUqnw0xxvQyw0fD7ocQdPf/FmVCWIyz7g7ibn2JAdTz
 mfrwolcoN8fM4g2OGucRnhS9a8XmLTQKwxQ8VGWLQUk1oGa5uLzoi0aS+1JQCQJrVhey
 uB1rXHxjZDbJoUa6wtMOhmR9ZaY87lf2BCFEeWlp4VuGWwP3VA5vhx/wnkvvrXlascnl
 3g5M46tZfZp58m8m5w7zEARmVpSn1/KAg59515k9jTo70Vv9bi88DwgzPMzwNsCtxqn6
 RAMeZFk50mhlyC6pr/2h69L063pYqRyiUafpV5LU0zvn2kE/JteiyViFxz7vczDANuJo
 h2sw==
X-Gm-Message-State: APuU4Z+YtkdBrWpjFQlxrR7Xl+K+6wNVMXCo/ACXXwPclh97g21Dloj3
 WA56IBmODxaVCff9bw7IiFnMFusCZ48EmJXHzvB0ajXtFiKLDA6NeCbIhXDX+j7wQCiLhawKEhx
 IBr21KAZkLOjdVnvJqrezbtNgaiMD9NA=
X-Gm-Gg: AZFdTZcW/p3ruseeUOk7WR9QbtkrlRs4QpDmQxPm9Robb0C9E+PHLaum2m/ispYiajq
 UghEpSH6VFbPNVyij0zeD1WsKuiqCR1ixhfD6ySHIU+46+ANLlWGzYPUAfcdrlKcoedf4yC3FAl
 /0yAIX9E2mfuISMCLiFmD/QpndPICVmN1FKsRCXL4ewPK95YtRAPwM+i8qmSJSl+Ny2pJQ2qs8/
 L38OJ3/uCpWbKLbgTEHfN3OvShqVsEym4E+I3zMD4gtyvGpri1ICQTZpEKh2uXSG9feR6SvN3Ak
 274nGHG0pSAO15oHMj7iFVolNH3/UyWgi3NApGMoWoJNxS4QOIUWXfleWgnEU7vXq7be+ma43I6
 92oAWxPbubvGBDXsC2WTSvF/gE4wKuJJDpFj08SdgjV6v8+x8fqbA0Fsa6vxnLZXP+BM=
X-Received: by 2002:a05:690e:1202:b0:67c:6e85:56b7 with SMTP id
 956f58d0204a3-67df447c38emr16079054d50.58.1796136433320; Tue, 01 Dec 2026
 06:47:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
 <20261130-hw-net-g-new-v1-3-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-3-8dfb4ed69875@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:47:02 +0800
X-Gm-Features: Aa3M54p4HM4mpo-DVvgxlt2xW7o3PRX-UvtWOA6gOUrG-ucC72UI6R8-o-ahsHI
Message-ID: <CAEUhbmViZyq3u3eVpz6pFCYOWLfVb4c2w3-pVQAYHpUEeNJKEw@mail.gmail.com>
Subject: Re: [PATCH 3/4] hw/net/rocker/rocker_of_dpa: Use g_new0() instead of
 g_malloc0()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, Jason Wang <jasowangio@gmail.com>,
 Jiri Pirko <jiri@resnulli.us>, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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
> Replace g_malloc0(sizeof(*ptr)) calls with typed g_new0() allocations.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/net/rocker/rocker_of_dpa.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


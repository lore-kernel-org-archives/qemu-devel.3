Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B886606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLFiX1ce
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMvQ-0000D0-37; Tue, 01 Dec 2026 07:25:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMvN-0008IC-8g
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:25:33 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMvL-0002BS-Mc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:25:32 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b502b9b702so138117277b3.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:25:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127930; cv=none;
 d=google.com; s=arc-20260327;
 b=SG9waoWJzDwWVbzPXYtaR+FWmjPM8FddzBYsnbXmbfBCWGHHBiBejAHgmjmE5MksVQ
 09wG99517CHKWWPhSFa+STbLI6dhYbzeiiJQ9/Ga+RkxInuvvoazMenBNzxbB4BmYyMf
 1t1ZR5hY0uWAZAkHqMUB93iI/LLckiMaHc19RZk2g64wnJUEPI3BB4ZpnIgxSnO+tOo9
 vZPJ1420h/kO0mJdvNpT7mUfE0W3BaJbTK5HkV78tKX+cGKRf0bfWn/+byAVYneIyB7B
 f0cUlWNgR0CMJh+zlAEjFjnERMQSaYPz495d5+WEQWITrH0hA9pmqLqMVhjoDh06NDF9
 nzLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=bl+yDoXwyUIl1pLbDdMSQd2hcbsO2RO15n95q8qUrRE=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=e1beV/7e8upAg2f3JMs1BBlxlI4I4a3oMXPSXyObhE19EakeWodsS3zCouLg++tk2U
 8zSc7HGiLyYeaBdGELGHwtMrEX+etPiuTUCtw1vfanC7h+ilcZSY/rWHGdIk5ec9AExu
 iUwqd/YNodY7juCjuz1dKrYCz5bGHgGgnmJkMwWDD1DCrHK1nSPvUyEn045nnEXH06kx
 lBi+WXJDCehDQg+Hy72g2Wv920+0IMw7UpK3Uw4I9Le//aMs7p0fVRFZ21VNJVr7ifwV
 00/tG+7cAueSou6H0YN6QX5l9ZQSDrYnsDvbw6PgxvB1fRM6JiSuMfU5yZ1vW4/zUR6a
 b9iQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796127930; x=1796732730; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bl+yDoXwyUIl1pLbDdMSQd2hcbsO2RO15n95q8qUrRE=;
 b=gLFiX1ceu3PiGdsNLss4rMPMDueWwBvRZAcXUVUWbX24zbzXsG06AhBF3P9UFTOS+I
 sTB828L8zXW2zQ9xoNIFUEIZCVta6Qf6b2aEnbk1FCB27sHH7n4FJPctuHaUi8L+t1+R
 MM2Gue/QenH4W/KIntBRZHWiSXZZZtfFWNyIufTLi+czjCEZNP74zlbs3Els77GkcfTk
 nLFvO1NVg5pZBlWN3WWbq1/zuG3E1WslS2RpquoECb4AdHrLrufVkTzEw7wa+g+0IVJb
 ZqoNBEsPbr2UYBC9XXtoiNKqShkOWEEF+Dg1WyOiOWdtbHDL4agkmWtwWAeVqHW9atr9
 jApQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127930; x=1796732730;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bl+yDoXwyUIl1pLbDdMSQd2hcbsO2RO15n95q8qUrRE=;
 b=fMTcDaRJS/XQmxhq4DLy8G1zfhuUxu7JLXR3GUBC56ipcVSP5RoueNYaie1U0rSt2x
 Ss7txHRbO2+TbeE+64xlBWxYKGflrVRAFZcscdbnKT5OWa4HqzI8B48v9e5e8yKLoe3Y
 uOOBhMSIGmdK+sjZ7ptJAQTvty2u+VPQBlW/8Ce28us5N0+ZLOpOe30MI69MncNvP0QB
 hYuw9APVGbEaTInXWBcuZNhXCDvTdmBCRi6j1tP3Gn/5cvdQNN4ljZYdMeW1QuRggV1c
 jCQnZfrS9jOnrhePPqV5NH4bZ+jJhAIDp4/7gR0U6XfhfwzSkllJblgeDvH70rrehjro
 pBlg==
X-Gm-Message-State: APuU4Z94eX2r5+Cq+egj7m3yOZYKdysjv5BNMAjtb2pcK05R//V93q/Q
 cQfIIvqFosl+lv709apzPEpSo1hjBeSXhzzOqeh3QJib9BXjdZJy8Frfe4nnsQhrZoyENf3Wk4u
 Vi3sIgsHxxCEc3uD6LiJ0aDMETAEX2LE=
X-Gm-Gg: AZFdTZdpVX83fKM66USlpMCV7Z5OMVZAg0LblmaZVnWVutrWbyxd27Rx5WvRntS2ZLL
 CpyrnvdT+FP7/hS/gwBObMf2cLMMgPJjktbTXR3or/UgWjuxJGy9eR6EsFiYwMA1df9GUoNvVxS
 wU0OaNmvdU7F5Ah8lDS/Awpw4GZ725AiPI4800UgwDV6kb30wrnf1mb7E4jbe2d9QVO2/taaktf
 m0zuW9QvVuP04Uy1XW0a1lksZynNy7e3O9ZDF0ue0gJykP1ASNKsu9vH6zmKKvnRCJZxU2vSUHC
 36I2LiZcHLO496u7qLpYQbnzKTTXNO+6gpWXo4ovL01eR0ZqiZFIhjGKOP0X0g+s5a7FaAdw3xN
 c00YhjkH1MR+Auzrh/mneVhAUYMCE3nzXHJY5DNtvXMq/plZ3JIxMEahdLUON2y1SLMutDBo=
X-Received: by 2002:a05:690e:1909:b0:67e:64ae:90e9 with SMTP id
 956f58d0204a3-67e64ae97f7mr5655554d50.9.1796127930268; Tue, 01 Dec 2026
 04:25:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-4-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-4-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:25:19 +0800
X-Gm-Features: Aa3M54pyYK9FEKuz5-5ScrCxfudFL_CirVGn_RzoLVEG3osWwZ-tNwsJ6vHTERA
Message-ID: <CAEUhbmX=YpuLUGV+1DAPmSfRy=Sz_KN+op8rkW1uy9SROF6YQg@mail.gmail.com>
Subject: Re: [PATCH 4/8] hw/ppc/ppce500_spin: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:12=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/ppce500_spin.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


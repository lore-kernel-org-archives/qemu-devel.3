Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212C0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlyyTmH9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHeJ-0000Jc-EE; Tue, 01 Dec 2026 01:47:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHe4-0000HZ-Li
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:47:21 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHe1-0004lF-Be
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:47:18 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-6767d92cde6so12340273d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107634; cv=none;
 d=google.com; s=arc-20260327;
 b=JpQgPDW7oHDkfl2e22osvK4Aug/VEQx90K/b3eTRLbIbArXfb9lPP097n5uP9ZgJng
 zWtQZwOMCJHaQKuhnswvK7/+Y+3SEmav8RC2bwYIyf2OF2rFdXa7PALHbCBuqydauElx
 UP/h+/mowhFiigIv91AIu2PeoF0VHrMuFkzrucdipahWgg+ws3+o2zn+xlt1tDBajovg
 qzlWUSzG6bGE9MmhAgIVZZfNpXn/4PC4tyRWkpzw/xbXUxYf7FJgWqAp4dOQ9UU1259n
 4CYdNbFF13ynZfphjbB5u/OwwUd0qLKQ6M0xww0hyLAI0pZFtew2UiGtmpQriLxf3VZ4
 4AXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FX6mFIgr4jbhPSWqwY48bNSsChN4EEJz6NsCCFGI50Y=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=lFzeO8FYADgZSDFt3AOv4NH1V9K93hgbSZVMbbDKPGm6sHHtHZRfHTaHVnG0BQup9V
 6ctWWWLSMDORyUoXeSc+wlY8DvEK8AqE77Kuj9b4kHWQGMqISZyvPQ+pc3uu3g15+tgx
 YaIESRMIzqaI12HAAWcbN65AynKm9w9+js33FhxvJY/kDuMrPPMoXu1aNNHbswfKwCoq
 ODw8t58DkSao4DaNY4eCqu9/NxyJgIbVs/Xz2iaOEwZDoy4h45qCezuAecyww/H3Zzca
 SEsiXNsyniExRCPPi0AGuPfuy8Ifs/4EzAD+JNkxO5eY27NLB02b+gL711HvL/3Cs6V5
 UGwA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107634; x=1796712434; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FX6mFIgr4jbhPSWqwY48bNSsChN4EEJz6NsCCFGI50Y=;
 b=WlyyTmH97KBDB+KtwdbGO9nJ2VJ12pCY/5LP/H9QXuZ4hpmLTs9fqbcLwe1Ln7bC9P
 cjoNfF+Y/MfBRLQ6PBqLhXxBxYpcGxgbwDvKawQS4+EZ9hvDYjxJGyrxv2jHal2KpJEJ
 VNyEw5FNhTPVRK9RekjecIWYshJiwe3KydeOs/Q2H0P6xiR1sVS9E+3wu7ojMWpHY+QE
 brJMI10nQuxXSS58Q/+aMWZ84+l7xKD+Cy1z2AuToTt5VOiNzRVmoN9iB05y0vq0uLiI
 y/YK1v378ySMA+ud7BK0t756AQ12gemnTxB5UDzXdm6LDGcdyDW3VRRixN+InTCuIiq8
 H7XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107634; x=1796712434;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FX6mFIgr4jbhPSWqwY48bNSsChN4EEJz6NsCCFGI50Y=;
 b=TYi8bnNSqJZpYFGXgIMgHymQAC77mXvbz7YbJpmEYnPFUJR3rkB5UbpPfcynIe4B16
 cnum21vcJfYp59Q2M1CwLnRj4bsJqFKA5jlvXALjz/joDAfl0xBMjHPi2/uVsuF/7GSu
 kHHf3Upv6gNTmscgzWcy/4lWkoG0fPDQacyBkQYFLbGKbG+INWfcO8I0jlSRoQySoPnD
 MSQ/As9RSPQcLrk2Tj8XYI+vzLJKeUbi1Hwwz/c/OoclTIGIlRtRQ/jf8f5PLJNg3dAm
 isfwpG3uJ8KnziUboeoOBqpVq6LZLxlWNPnRcwgOoE/5+ZutzwZcvwZXbzggmQ97/6rF
 yjlg==
X-Gm-Message-State: APuU4Z/wGEf4H4QEiBie3+MZZnK92UtDCpCK3VWh0eLWdp9ESowiQ+gg
 RA1G2jCAO9Xmv3wLJ0XsW/C9vof7ber7LHaAph0unxJ4fp5zXrG+LpNZoEkoZP/UjsL+rW1dhOQ
 HW2/tguBUyVtYQoa9eNHVVBbV/PJY8nk=
X-Gm-Gg: AZFdTZfdE2EszRvkM2ivQUxLFhLB1PBIKpvdi0VaqFIuoptAq8xu/dNwCFp2kYfYqWB
 bVCiad0DceXDX1+fOzmcVEK67wa0894lGRRhPCaVA/EeMuj7tLGIQsNJs38325bVndNzogPkdNn
 8qdhHiDpjdja3kwRe9Ha5LD5P4zGVzcjaPTd1acTngOvaYtB1BxslN/8MSZMZxkpV8b9iLeJ9wN
 DApckZqiuHDUgq4/9b2o2vdiuUceYT1STlek4He5Rj/61I8uOK0tN8gjwKmXtdBHX1AVcfQXOkg
 PJWIHbruXv2FUkVq+F2A0+0mm54GU4zKQJOqBeuUVumWKH1oCYeNTfkcC9Gp52DeBaA2PlBoidA
 oC1XgcAE0Us1AqF+yhIrCwGoJdtyvWN1tlvfu2pKz0pHwi3nHvlLRxQSr7OZEyqstnHC9s6s=
X-Received: by 2002:a05:690e:144a:b0:67c:1fba:b42c with SMTP id
 956f58d0204a3-67e03d05ec5mr17444418d50.45.1796107634344; Mon, 30 Nov 2026
 22:47:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-4-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-4-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:47:02 +0800
X-Gm-Features: Aa3M54rpXV6cZ_LopE58ZaD9pxwYqOipypSkYNYgPNm99PqJT9KwOygNnyOIgIE
Message-ID: <CAEUhbmXuybpUtcOUXh3zMA3Y1ADdHK0yXN+qqJYw1Ubo_0g5TQ@mail.gmail.com>
Subject: Re: [PATCH 4/8] hw/audio/hda-codec: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12a.google.com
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

On Mon, Nov 30, 2026 at 11:49=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_HDA_CODEC_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/audio/hda-codec.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8E7606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcYXOfnR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMwj-0003sF-9T; Tue, 01 Dec 2026 07:26:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMwW-0003p1-D2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:26:44 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMwV-0002Gi-28
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:26:44 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67db763cec7so11862516d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796128001; cv=none;
 d=google.com; s=arc-20260327;
 b=kNDdf3ctTkbGmndFsWL2Wm2Yih2SK6ZfKW+cemeMqMU31b1WZZX/jkJXKz7ArOTH5p
 pLd2dH/7MSm1h8CXW0AhrFavE3G1xGnC09qo7lLbFYIvs4UTp66V5BElWnCerG6hDaXp
 MKAawUCCj9nEwTl2M3SndhvQjyU8t/Fzu4j2y+lV07uJpaW7d7QJsfsik/M5tyS41KCR
 +YVeIA+O8lc9M0A+4456xCI1CD64bNl0e+jPqkm2ONSmZVaCgTlyl6oudmB68EbgY55p
 4A+4dFdi5osgFH79pXheN3+aE7LQhvgdaE/0yQ0ujDjo48XNhW/zO1k3rfKedO6THIR6
 J85Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gD6IZZ7E3wcTi1J+Xxd3kYLGYEdKT38s6Ad0glYOuuQ=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=VBSyQNd6nOMNa/UVZlz1dbRdj2hQBlwnFuHod2PYx4Mh+0GXeanyAjJbJiqyvi2gTr
 S+bWhTPF09Laaqt9/rTyrUYJRP5SKPXedMuTgPwEklXZ38vd60N6ierv9zHI04APaJP1
 8xTwWDQnm4SU9gBFgsC1CWDHvnP0nOVQ+r5HU+gLXmz1Kk/9Qoz5CzAhKuU+JvnItgYw
 P1uE2Lb0RTHKICo92xznaaB2xU3vzyhTfhYbxoSN1rbIkPReT2WbgZaOPQyW8CB6oasm
 qNylWL8pihzfyvO1nr0/FvSoycltbPT5ptfZiwMNosRQMyqq85nJKe/uoM3j3ZIORp5L
 pE7A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796128001; x=1796732801; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gD6IZZ7E3wcTi1J+Xxd3kYLGYEdKT38s6Ad0glYOuuQ=;
 b=XcYXOfnRC+6TndWERW9i6pN/ESud9lR9XP9V3ngyyjI5MnBMClaa77MctC3XYJ+/j6
 jRoq25NuaCSR+U0KyaYn7t29r9igTB6UqZ02o4KSekR77ivrN/2/DuabKwTRqdbNcz+G
 upsULUoj/1+rQ6sFtdosSWb3AxI2ThrbcTco4dploggLQBMSSkT+X/4mubGRICPbUqT2
 VXAlQfh/u5XmaMJtz+pt+wPWw/6KDlOxyjBZo18C35DiBoXwbZ1NJOLzT05IE9ckwytW
 joegkep4EQpKUI8iVl1hHZ4JvmABz0OiFKjWeG6cJcFxqV5FS3sGxvfvC3gjFtXq1f3h
 k+cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796128001; x=1796732801;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gD6IZZ7E3wcTi1J+Xxd3kYLGYEdKT38s6Ad0glYOuuQ=;
 b=YiBA2fQdfNlYy4U0zRs+1NJ7u7QKwYhjyl7GHvpIZDcZ4NT/EG7Z5Dhd6KMG73Xc+I
 9p4do8FPGrjbc4Pm5wXoeuBVXkx5EcVXCJlaJRHisXVqZvuO/eEeoOKpAqGneoO2T9r4
 tgo6pk8GfEwV/3Kz9Y7ASAediNvFCt9kjqtVBkT43ML/fC0xb2k5RXZmlxDtd7DTklhW
 tko4LQ1YnGm9fd4fTmGLGmKpGHcoJK5VzgxwNnS834IH22/EFyYJfPoneqIWG1LV6GC/
 EEgOdVpwmg5IXy7bDR7Wa5pVmxc5NlndGEiooAitfoH92w8hADc2wg29CQEr55E7XOyX
 DYJQ==
X-Gm-Message-State: APuU4Z/t85MKw0E7gLPBh0v/w8WP2o7hAjuXX047RXPpqSZLo6jKARZx
 deMuqcHs/ICSWk9bMdxw6LB5UalqIHmEKiSapJyEOEi60qPYVmUYTyc+/DQ2KvLG0IJpSM8Suzd
 7ZgY/TdZ6tSDxl8TAvGWcyH98wpsZgtc=
X-Gm-Gg: AZFdTZeZTNJ38RsaaPsZ7+ouEBVF4QZvAtQBwfpMioRizPvDB5W6qN4j1FuhaVY9gbc
 FlF+N9qMO0eVBnHbZhLJQGKnMx/QCxW9nRreEY2LPK7T31jEvFOc5d4brqGAhC7yLn6sWJKl10b
 WphiwfkwBMQi53Bg4M4Y/ClRsvufxLudp8dEB4FmeCmRcSwBtbFFY3AO+XCoyNTgXxaSQJAXqTz
 HgCe+O+OKVeYn/sko6k79p6ZiR5Ls+dw57emMlXXdiQT8vm1iTE+WcSk2BjLldSJ1rArRTu4yl1
 0XbvQXTKtYIbR8K4oT2mh/HcKOhJ04bttfYcIH15MdZusvs9hXScwl6SajoE/omYoLFmnyR/v0e
 AVss7eGtwTh6NjiUOU5lMwSRPdXslhUJqJcuGeYEYEKykHSl+OUC9bhAanSeXK8qbilLXoyA=
X-Received: by 2002:a05:690e:1441:b0:67c:2755:711d with SMTP id
 956f58d0204a3-67df450134bmr16702468d50.131.1796128001597; Tue, 01 Dec 2026
 04:26:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-7-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-7-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:26:30 +0800
X-Gm-Features: Aa3M54qj2-Ej8BoiYRH6v-ujuutEiH5dyxDPsiyakN3D8oGe9DCyjndXVO6MsRc
Message-ID: <CAEUhbmWMJ_=X02yE_uEWTrjhsQYZaPaf1EVsNy50KLdH65BdVA@mail.gmail.com>
Subject: Re: [PATCH 7/8] hw/ppc/spapr_pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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

On Mon, Nov 30, 2026 at 2:11=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_HOST_BRIDGE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/spapr_pci.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


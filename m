Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C478606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0aCMSH7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSWs-00089h-B6; Tue, 15 Dec 2026 08:25:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSWq-00089P-NZ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:25:16 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSWo-0001JC-UC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:25:16 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b541ca85easo23650a91.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797341113; x=1797945913; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CKN5ckQWomNsoq1+vOb12OkJxNbrJQ88C24LU63lwCY=;
 b=W0aCMSH7NT8EDXndFoaGaSw8sXeSgppknOJRLmJPUL5pYZzm6fWwC1DsTdYkDDF7IP
 ydQ2/pqOSZe3VYqOJqhr/4z3ygX9PS79mmMxhQoAfxN9ozo989hBPemjvGpAaiOeSsao
 We5HLji/XsNblNPQc9tjbmUaj15skg4gb3qk6ES5UJfY+7TeQuXYbFSR3OpKb8GXhxBP
 jPv0Fz/B1KNm9rm8HpcZz4KFUf0Xd5qJT/OWTyiqq71T1MpW4G/xfbPvuhQGwHd0tw6D
 XhbEZeurq0iRgEORU05TrEtP1lQsDUtxm+blkA/k2/h5jHWklXg5CGAeDectxNqFPyGF
 8jKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341113; x=1797945913;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CKN5ckQWomNsoq1+vOb12OkJxNbrJQ88C24LU63lwCY=;
 b=UNW1zArGHXUzecbOmbOhHOTOikekcikFl1MpOQSQEF11Kw014L7GWEEXe13g3pJcGy
 /JVWqkLvXpeHY6vXxv+Ufh5YZiYSTDH6yoRIzho9flKiQchC3NOmZt+ZInV8kGUVCHbM
 huz9lX/72MSKsQd4sgC6fu4rou8ARkHeEd44a3ueLqHy6JJ7MU/97VBo4jiEdpBaLIA6
 0npnJZXY5QZfEr528MzM3yKkYoXX08U9v/uQVx5eThVGSGJDOAB1Fao8q0LGfMl117wz
 am+VfuCcM4iosHhrWV1twxdTgCQ+4eTUoJ49sQTgn+AXsCV8+lrzH28Y2In1/7BL7GG6
 SY0w==
X-Gm-Message-State: AB4q+uHuN3TyOU7IwpY67Ptc2EnKgM9Gbv+fllHpaJ18MaJJTJOFAT3a
 y03A2J/9aPUbskyJom72P48cEfLpdPb7DY7Pr9EHKjZ/M1NmerbCyHNP
X-Gm-Gg: AZFdTZdp+bGbeTuhj2ksY4H8g14xCklHHbYkzEp9NM5N8d8OS1z9Ipi2hw1qiktDebY
 U2tGstaIGn0XFT45WSInUX/8InnpgrU6zBVyq+2yYJOvOLLqxy/7UQc6BQLoe+ABGAofz9/gc8j
 +6ccmjzmyOwtghUJ7Lqyd+PMZ3YvEzs9yGIUhmsLK0AhO+rWrGk8NfW63NQU9GbzGRKrdRNzDNu
 qRIICVo/bYH2JdObfzhZmKqmbiKYwLqalDFgvdrS/ii/N9IK2K2e6bXpfoR72CossLPbuKPvRJ8
 vYWYuDX/SvM5US5iRYoQ/qLg9lTi5oGDScooUKd+wxZNR9SyOS/P8KS3WRE0ppPoVoGYybJ//7J
 EpNKwXStgOW9HanFM/z4jkf9/g/T8JtC/8wD39EQSrILTcBajhs40UJTvI5yg0dUNB8NcWnaXWY
 52zG2pqagy18Jv558yYt0rebGHY32Rs9fv+D+M81WuhJVvfWhKEuRMgy4bPuszWWEEOtNU2wNdM
 jXeO99qMXCsA1aOjvWNJL7EBjOm7sXZ09zfRwjItijiWC5qYk5Vdpoo59cT/7PQwi13jvBu2Ptn
 02wVzpyuKNZRdqSvjnLNmDIimMZ/4+V6aZWwFs7Ugv07Pm4BSSsNCEsFqgRepRHmMi2fi3gZNXX
 TDr4YwC4o8IFXE4zT6+cWZBEbirX9vJMLV3dWEfPmKhERxTYet6WM1S92btccbgd8
X-Received: by 2002:a17:90b:4a8f:b0:3ac:9c37:9422 with SMTP id
 98e67ed59e1d1-3b931331f08mr3591841a91.2.1797341113111; 
 Tue, 15 Dec 2026 05:25:13 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([123.116.41.212])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95e36sm4159938a91.4.2026.12.15.05.25.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:25:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/3] hw/riscv/k230: add IOMUX register block model
From: Junze Cao <caojunze424@gmail.com>
To: Kangjie Huang <flamboyant.h.01@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>, Junze Cao <caojunze424@gmail.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>
In-Reply-To: <20260813135717.2758-1-flamboyant.h.01@gmail.com>
References: <20260813135717.2758-1-flamboyant.h.01@gmail.com>
Date: Tue, 15 Dec 2026 21:25:03 +0800
Message-Id: <179734110350.5774.10025846426628062837.b4-review@b4>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=caojunze424@gmail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 13 Aug 2026 21:57:14 +0800, Kangjie Huang <flamboyant.h.01@gmail.com> wrote:
> [...]
>  create mode 100644 include/hw/misc/k230_iomux.h
>  create mode 100644 tests/qtest/k230-iomux-test.c
> 
> base-commit: d49f87606ac1a6e15701b26c1b16c5d7e948ffcb
> --
> 2.43.0

Hi Kangjie,

Gentle ping on this series -- it looks like there hasn't been a v4 since
the v3 review back in August. Are you still planning to follow up on
this series?

If you are busy or no longer have time for it, would you mind if I pick
it up, rebase it onto current master, address the remaining review
comments, and send a v4 (keeping your authorship and Signed-off-by)?

Thanks,
Junze

-- 
Junze Cao <caojunze424@gmail.com>


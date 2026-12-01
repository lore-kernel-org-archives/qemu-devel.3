Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583CC606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0BJbx7B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNiF-0006jj-Tl; Tue, 01 Dec 2026 08:16:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNi8-0006hq-Pp
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:15:56 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNi5-000121-SU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:15:55 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db6d4054eso13058933d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:15:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130952; cv=none;
 d=google.com; s=arc-20260327;
 b=YBx++yv5mLqtMLN/kWkNkhouFH/QDt53HMJ9k6oD/LNr7ZZBqD+4qA+Qf9tgxi3i9n
 QV9gWfStHSt2rVA+o/a5wj9ppHZiqn5/6bcc3edpg3mdHLmJvRHjoLjeM3ZajvZEJG5T
 E/gAqwXCjmy/B6TuoSJpeIIb72aCnU8P22Na20teZQZ+G9WVJPBDkMKhJdL6ZfiulmU9
 n03eSuH9SOZSkIRC81ZNJY6IsdVvNy/kfTwV6RNva6YceWlr2uPDYL1m84+hmxhVhHHa
 gBJZfo3nCGtlUbrkehI/Rh0E5R6CUIShulmw4+lqOKh+ggevJr+j4UkcRIL2mStxA3jA
 q2iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=L1kWua/MBhOIQuEUM95ZtvIgsZhVQds8XGYizGDTJUU=;
 fh=mhSG5K9OwgsUxHxPuGW0ySGPy5UqjaxL1hq29+vcmJ8=;
 b=NYWwsale6T1gvcImRw+mX8eGecisf3WsHxAnPfN+6nrC4TU8ZRMrFeLmOH+b996Pwg
 1CR5YOWKUXyrjjt7ueW7R6NWVe1d0ggVhmP+HX4TvPLtVrigBDA6Tuybum1xUvrCRcwD
 9ulBTUg+PXyqkyeICilgIb+GYCEU6BqX5eZZf8R+++JmaQWV8gD71txZaeb54kKj07eR
 rFaotfB4bHX0lgM7vqNv48uKiim96s3PQsLY5lGu++fyT9nlFiLFu1i3DTgyybMPICEX
 9nrQPixmH3ZY+aFW1zO1R3h6tVwO0u7KjcNo5dJkpmWT9jVwD3fVlpJwOhF67uLbDN/H
 8klQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130952; x=1796735752; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L1kWua/MBhOIQuEUM95ZtvIgsZhVQds8XGYizGDTJUU=;
 b=H0BJbx7BMIFjkIH0l/CQBPldT1oUwhZUW/+FfbKFvBL8LYiMSXX0j64C9PQsqcpp3K
 PXc7vhgXbiyl3e3QLCnFN3SZdDOPf/T09+f6BVkhO3hbK3Ckwz6bq/U1cKWbV7Ue49FX
 kRiFDe/nEfc6slq9oD0mqN5Qnlc80adwhFmEjrGOXrCm86eFPbZK/PJ/xt9yZDSJ+7yR
 fIvXDIa2Xd3lHbEorDpwrwqEgrI3cj+06dgnwpAOqzWWf2/1mO1PUz83/Uxy3mtCRSgv
 PoGS7/IPuuqfaXcduO1pxUMHmoUpv+fWWI8tCQkICmunhoofdzkI6TZfTNdgW/nqc9/z
 8VUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130952; x=1796735752;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L1kWua/MBhOIQuEUM95ZtvIgsZhVQds8XGYizGDTJUU=;
 b=YaA/xta5rubYzfI7xv5oSKdsIe0ZxvpYgf6UHArREJIC1FT2kDtx+e7iJDKQYItECy
 ZN/5T/GLeX64AW2MVwf8P9ofEeldeoLJJUbRNhJWQPVSxNmQqPw0hVr0E0sUZf5m8Al4
 BbetpW3k6/izNpPCohUtMviq/wGII9Dr5JN33XeoLM3+iY2ioA0gRzV90QSNZSk+yfRD
 aqmyp8cBqiEZ1QKbxzPDb8Lw3y4Cc74sKFc2mEFBXcQqLmJyBGi6j4IVkrt3z8Zyw/d9
 2t3Byvtjw2KeDoD7WhH/xTgm13nXwS9OF9RPDWo+aUkq+iYWcpT+R4AYIgdXzxDM4qtf
 bx7g==
X-Gm-Message-State: APuU4Z8mxAOuAy0ctqWNGFNeVZJm6bGKZCpcFmT/bpE9+KnSdoQdKfSL
 dL1yft/kHFTUt54bQHOoNWvUEJ/kJRf0023GpNHbyA5jNEkd0UvLzoLK+bkB8NViFQMA2SrnVKS
 mmOj93iA1sTDjEgcVOXC3UJY8B57plPY=
X-Gm-Gg: AZFdTZcqan4AOozSdxRb9XF3f6Gd2dxCnEW4WCCEt31/GMKbVQCsPV8cKPpuptX+xy/
 9J6icoMX7/LVzY1G66BjRQXRtHAFkKfRIQ3w6OZZa/ISigacdcHAPAR1CcLEfHzuVUb928g+xdg
 ypRpAscj3qf0txpSZuekMR3c0iQoZ8zXZWqb/tY0Z+HBhI81fd5SboYddAsDMWc1uDZdwFQDxao
 o9H4QBLfR/lEyp1jJJz+6TbL3XmfMFJdAswTEQMJfirKuYliuVOG016heIxVswj+MPbvo+3Wv4z
 8OdcR7QbX2eUBfv3O2vxL530GP8oN080eBkUwWTdAdXF1m5l8X49I0VyjRIcbhkovxami49HI2h
 4mSOgDB3P5VzoyNbc7sbJ6DYTkd7eDdrGaGIIJ/ofAfXTQcJiXzzRjRxbn21xHMj3Wgw=
X-Received: by 2002:a05:690e:d49:b0:67d:c1a6:1d0e with SMTP id
 956f58d0204a3-67df4487eafmr14014091d50.94.1796130952203; Tue, 01 Dec 2026
 05:15:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
 <20261130-input-resettable-v1-3-e5c5893abf4f@gmail.com>
In-Reply-To: <20261130-input-resettable-v1-3-e5c5893abf4f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:15:41 +0800
X-Gm-Features: Aa3M54oexYTHJSjzc4DfgMwZbPw7nQvKs0YoXtb0rQcMaM_CIA3fmWk1RV6sPlw
Message-ID: <CAEUhbmWnQFmujtgTqjyV=xzpV4Ck7nQvPOsvpkqts6LEME93UQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] hw/input/pckbd: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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

On Mon, Nov 30, 2026 at 10:34=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> i8042_mmio_reset_hold() and i8042_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/input/pckbd.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A868B606A33A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl7oU4zt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO76-00039C-3L; Tue, 01 Dec 2026 08:41:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO72-000391-Qj
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:41:41 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO71-0000Ih-8w
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:41:40 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-6798eb0d190so9441548d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:41:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132498; cv=none;
 d=google.com; s=arc-20260327;
 b=Kmt3YTpeIT9q7IVxtztYwbAfec2b93BoBi2uRh+v6PByPiGaHTA8Z0zH516s43u8J4
 cfe3ZLfjggh7D21BU6yIeaVvW96oSvxWg8suSy53xvvwmmKDChf+pBn/rdKETgtyXnZ+
 h0Z7Qzn7CX66m+f6wv1n31Cw/2xRvxMAoav8tAyMVYysWMUzjC4tLlboRBNyiYf2nset
 HYYXh3sIH6O5mqPB1ef5VbZfgYL/ZrpIL1QCIj307JEHzHJpGjnMT/lpiv7mBJqeZ6tR
 5dpgKpMC2egId3xMORk1+Z/5o6CRDZ8Zklwdd25ZAUoEO2jxtWKXsGLDLN8YWHlHIuk3
 kbXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=t7OiVHWCmQkE0t+ysPCFn7Vi+wUJ+jNMQVaZbtq6Wok=;
 fh=MuU8N0uWW7PeNKqGeUofsHdO7XwlZMrJJGHcs/6hKRI=;
 b=abJxYSgvOuNv6/nFNLOp2hlnVb8aSeU3+LaEDiyYs29yN4X86QgtkD4WDvUefN8deb
 KjBPj12N9MQ/P1EF4oqc1PKAGlLhTczi+gWMKwwofFAHRhNgRLuqMj04A6GrZ/cJr9dH
 8UXNiomcukILJja2g1SJDh2UOkrDUAonyLM1fTGuX/IxChwQHLrMDQvFWCeE040Nvo0q
 lLCT0COME37338OiRDcJRD3ci7vcygbKMTR+9UX64R2ssiXCjB7FKKR+78BQg8CBLIBE
 BPCaEtzENVG4yCzWxQ7VKjfI01YRx0wIha1d4Gq/Q+R7Elb8JbLUdCuTK4Ooitoz9M+p
 nsoA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132498; x=1796737298; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t7OiVHWCmQkE0t+ysPCFn7Vi+wUJ+jNMQVaZbtq6Wok=;
 b=xl7oU4ztdJx1QpvDNCzMWrITfeUEhEk4xrlf+SIsxei+4bNJjsSTiLWXzsloC2Rfv4
 6K2STOjrl97p6nXEsYzVzAtLXrdh5l/OC3VDpfqRB6WoRJBzyxbTyk63fJrad23z3Uw7
 1zu1Y0ZbSSfylm+yq423M/tKJBRVzEoG8G0A+wqNuY0QxdX8sfZIau4Dt78Zaoj1l9cq
 83zEUZ0c3M/B2z8DcZZZHCwPy9xnHk+6loCtxaNj3O/5dcC7s2JinLDwouzB5KULrIZA
 GyZGgrjkrs2jy+Z8UFdyWkBVyERr8x8/ZGd1Qgg/Rncdw//oqCOCrT2ZCWlxTMepfUfv
 9HWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132498; x=1796737298;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t7OiVHWCmQkE0t+ysPCFn7Vi+wUJ+jNMQVaZbtq6Wok=;
 b=a37W9cy/TIfAoV2+9f1Ecbi3LoRd4bszlbemr9tiKqEr/YjTGOUDREZbRXCqvpjkUS
 sgZKXqXWX7AGn51xflvLHRo2faDB6rDO43uqUrx6FNQ1fooMCNzDhLgK+2VWgQvDoigQ
 iPcwRH2NJg4ZuGrswIXy7HAlqyW6asDmkKol2b8AumnCwHaL/GZ/C2Pmh2NyKAKikdcn
 RBDJAwKYJYTo3TW0Ni3Zv9N1l1s2giYgs2cL9gYmW2OndM84ioOj7yTtYwt7M2ngs8kj
 lEKlmFPTu5Jb7c56FGOjG4Ump4uSqTYLb31gEermYfhNWl9vICGyOutWu15fJ8vtB8XM
 l4TQ==
X-Gm-Message-State: APuU4Z8Z19a2jOyQ0dw4fAkNDVLoaqGusvEpqPLiYM326QPVxtGhcv9H
 wjvz2QPCemqskYS3e0fC48gPDO5QJoSCNOk06bfS9/qv1skVP4riaI3ivnTwzSehwd7xdXoLEFq
 t6N4HZoQwrFGKWIAJUG9pY/4K+KaxP3Q=
X-Gm-Gg: AZFdTZdI4/STZkIHGq0wFOSAJ7/1Vd4Rz0I2aJctLbuA9Niobnfm6DM7wriFkOc4Jue
 Tvf5PNgmqitpCNhgu7K2UqGCgcKKqQcIWvSemTiseENtW5lM9zaLoNdMrIfNH07dBlhoWc65Bnp
 RI+G0agSGhwAov8MZw9Cu5L2yjtzJyQBYekhkZS8ghkDG0DAocHLs9+Mlvf7XHFkFjLkkGjMZOt
 APq315LczmttY+IZhgwIPnqfTFEENFio8YvL+vuPePXaoEqVJ2xnj2rA9waqU3tjomdl6E2w8ap
 bgqWPpETTzflOf/7jyBpO80oqPwgiAj2G93bTaqn8DQTSJ1yGM6QscIcq26+N9m/ovTjYByreI3
 x9tgDkFFUQUc/eFtn/y7/eZBXeneC1Gs0OIvd6sWCenJNGuDS/KxNwkVcfyk8dAgxH3tSegx72u
 im80nTXRwT9EDG
X-Received: by 2002:a05:690e:1446:b0:67c:1fc:2a4a with SMTP id
 956f58d0204a3-67df44556b9mr18981927d50.79.1796132498095; Tue, 01 Dec 2026
 05:41:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
 <20261130-hyperv-resettable-v1-1-bc96d292edaa@gmail.com>
In-Reply-To: <20261130-hyperv-resettable-v1-1-bc96d292edaa@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:41:27 +0800
X-Gm-Features: Aa3M54rpWMJPn7CDtPs6Jzzel0PaYXhPwHs4PtlSLQNwrxgGk5xmwPffFC0Ap2o
Message-ID: <CAEUhbmUEQqNukQLr9uUuwmOu=7Wt5q17B-UaSVtRyr3EtKO5EA@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/hyperv/hyperv: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12e.google.com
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

On Tue, Dec 1, 2026 at 2:34=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> synic_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/hyperv/hyperv.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


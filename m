Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315B2606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bG98dAdn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO2R-000197-D4; Tue, 01 Dec 2026 08:36:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO2P-000124-5J
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:36:53 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO2M-0004l4-RX
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:36:52 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67da69e7c31so13195881d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:36:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132209; cv=none;
 d=google.com; s=arc-20260327;
 b=l35YE4wDcRWxoHkic9IkJhb0obSbB+7TTB81p/gsM7P9BoAutnRIlf29NO5B8qMT0O
 GzeSnpsknBBw56NF/15n9za50fK7IpVVN5uojL6/eQPptsWgQHYRFCqCyz5ssIaewdVr
 h+gStnBmmEGcdCrNzLQEmfeehdPhs8qwz5HuJ9o4j2Lq0Fy2J+NMO9pFRb2cDHcIJVIe
 KDXaFG7U0MbV5n+WjGadUAWJk6/dcEgwygv6qeddx7ypLUmsks+I/g2JioRb+6qqZ+hK
 inDJ0cK5dTEgoJeEZtp6PQqq65FMPM1cstcuxVxYpyvNT+xJ7zXHzBm6BSSBYtEhqmYh
 6WXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=G6mYTiaX68woGHEc/570UJPUke6CSX737lVLClWJcJQ=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=nvvbxRTJAAcWSJNg7a7sFh955Yc9YIk2oHcUzey9pitrMGuLb5Nqp0HmLdLbLs3yoh
 qgePvcEcn/547Wa9xl/VfCB+83FWCaAsRYktzgoVChRVGPxRFTji1H9mgZTTRWizY9FH
 VmFWMfXnxdwsWqGxzKD7CK09l5Q2c7EvoESXlpku6XcOeX09tgFSOXgqUISOW3meWIjR
 fu8YlwopCctn6uqOmElKLsn+wkteL+NYcGbFFmWB+ZlEcd/9CjgZ2n/IENj6buiNY/kD
 kUJgYg2HHY5O3PUJh9n74QWhl9O9yWezomc3jGxdZ3vPunT4+xP33ExHw8HIhhFCak7+
 nS2g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132209; x=1796737009; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=G6mYTiaX68woGHEc/570UJPUke6CSX737lVLClWJcJQ=;
 b=bG98dAdnqDiiwQ2o+Sn661/XEBTUNjNEh+HpFzQYuba+sdyZ3svxLT6iLej07TQP7h
 vvNsQX6xJyhlwuPxHnC+PIMrr09pd1ZzfKKB2YKLKepxdgzYfO5y6KyBwDn4TkuvaeEB
 V066LClgxNWEH3RiiY2G+UID47Nk9zPUMqmlXA9W6X/x0dItVAJeQv8eesf3jd9t7Fzh
 Bb3dMCMdIu7zxamXAu/Oar3az2ImB71GoMcOqlA8QFug1tnRELjrz/DV7uFtuyCTXa8C
 vRhPJMk4GVAyjok72PvMn3jk26ZpwOiKDsBUMEU2F6ZI+DtZjRBQl1OEI6lcOnnEsBGC
 +PTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132209; x=1796737009;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G6mYTiaX68woGHEc/570UJPUke6CSX737lVLClWJcJQ=;
 b=ncxCeESDGoHktzqXkdemTnbC10A/+q/XFvPlfozWlZdUPE9/Tvv9c5txNlNLdpgblT
 aHdFufb8CfOg6UNRq5ssN1r78WZncSZFlqRbvv8PNFBINQX4GE0QL+ocVDn3AYoXIUmq
 D5C95F26jvCVtpjq+EISfLCTWtThM8wEp4sYv/+tt1i5LBrh/aGxySvmnJUUO4XnASKI
 B+dIZV/cFyzkR0lrQ9Lk+seJRY8VxCMkyKoMd3PdKMokajC8YvcCvbertlY8+UchBpwJ
 7myytCq4OPykFCKhdlX44q0HPmGZL5CEKmuwCLoBYI7VUPYfzZjvUr4NR2WM2GcjvbMY
 4DVg==
X-Gm-Message-State: APuU4Z/CFfYuKTQNUAb9RkiOV/qWZDXJ3+pYrh/SZIuDY3hZn8ZN7GIn
 TlmZ0JcxlYSmt6q87894al8lXU23BsNVIs5vpZH+o8bdmSlAXk2/zCC5D6ncgLGQdQrRR9av+a3
 jrmI3s5/Kklv612U2MfqcLA2YV4lgWTE=
X-Gm-Gg: AZFdTZc6sZPR+BwFdaHIyrMw1Rvennkyvuz6pl3XcsJh16nWkPBhkVRqA9WwOaHJqEf
 T17dOxwbyBY3TXuRTAOIQ/K3tddh3Ncz3zLwNnRmZceqOSGpHsVyYr9t+zkUtYaI7JWJ6jT+qI5
 sFf73ijvdfI8aFYXqieDVOcR6KEnJgkktbOwMt1syhU+ceFMco/Q9Pf80ZKtdOVeUX7wZXXrUoR
 EI/lHnJe5BsXYnr5hSOa6PFDJdvNT4HvErAO3gPupPxXuxPyCnyBHL8TGQ4kJpURA5p8WzxzAY3
 6XU9ksRtx+lAVQsUoHGWrQmD27qVCK7r8Iy0C21ouBjwh9oABmxvdPv3DZq5yXX3binGEoKo0CD
 tKmNb/VA4cbNkw5XLlqGCURhycCY7LZM5FPs4C1yU22EDAx2n+VeVDvAnvARra+U1vgs=
X-Received: by 2002:a05:690e:480a:b0:67d:b197:82eb with SMTP id
 956f58d0204a3-67df44916c1mr11498782d50.70.1796132209479; Tue, 01 Dec 2026
 05:36:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-9-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-9-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:36:38 +0800
X-Gm-Features: Aa3M54pFj07GF_ym1Fhw-J1cwWrvNDa8C1bRbjcUUc-PWVGLcGDJ55khy2I7kxM
Message-ID: <CAEUhbmXCMtc0DGnS+afYt4mc_Am44ptE+By698JdR3DZa8T5UQ@mail.gmail.com>
Subject: Re: [PATCH 9/9] hw/ide/via: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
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

On Tue, Dec 1, 2026 at 1:43=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> via_ide_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/via.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


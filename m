Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36B5606A339
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVX/Rw8q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHtz-0001VO-RY; Tue, 01 Dec 2026 02:03:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHto-0001Up-5O
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:03:36 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHtm-0000Hh-NN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:03:35 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67da564d9f2so14729251d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:03:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108613; cv=none;
 d=google.com; s=arc-20260327;
 b=C560CA9ZT/BtbIboPFxxfLz+flalmvTVdypBlcQu6hx0FKkhFpON+tDBMTWMAVdqqY
 Jr7Y0uzjjVmNnbQAM4bb4TqXL8rs2imHU96vlkjhdF7HU5Ay73FpQSQ06e52eBbrdu2R
 m+vPWCAJuD0+6+O7gf59SYTS7c4YWaXJ7j66N9/bTV0JmlB9Phk0E9pfS9gNP6VZYiv7
 ULKN0lGgL89j3FBUbG+fwXrzd2eOs6HtL+PACwXlJFeEpU9qOQlX+pQdLDphRYVpqpCj
 WvGPzdXYDUsRYqMq7u/CLwD36ztrAJRujQbaJUYE3XinYiSUA7RAIHSqSqK48fgoByzA
 FoMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CD/1IZaxNRg6ggCnIa3JVqhj0F2GsvaFcDumkB/Qj6w=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=X51sZH3G1BUQd38tvmFyUB2PgWaz0DWiBQG1ljyDtIHaHXFU53xDJkWXvumrTYN6Dl
 vr2df7iow2A3lpNBSrC/KP7A9PgbLrX7b8pm+dVIurp4gpDifzirN1XbrqRt5+QDYcz4
 XTYxd7XO0LinJNJmZAvDUGt/8hsRzSMckTdVt81WkA0RhlTEXD+YlQ2u0MCYfksASdzn
 cCidUPopm6s3qn81uW1bOi/PvShaVkc4Rnjd6V6vke9+9nvd/sVxUDcq/HZQHeLgxROQ
 Ycy4pLkuT0/Ynin2Z082oir1CwWx14PmX9mXkU9IGXn0tIEQT9/57ZY6hjwO6jf7AU5Q
 o2bw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108613; x=1796713413; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CD/1IZaxNRg6ggCnIa3JVqhj0F2GsvaFcDumkB/Qj6w=;
 b=aVX/Rw8qr4ceVmisd48HtLVkmK/54ooYK+31pfkdz/duJxfFz5b51z3QhQDgzs3nY9
 1rhErHHNJphBy5io9AMGrZAh2xHGYGx8oZoxUoWzxCXauHfH7mjmjY/xxOrcQfASbACk
 H2CmJn/nVn6mcZipAybVErbh5VTK/icT8Uaclx9aM8mK/AC6VVe/NOkFXss+sM+XVybB
 7hCJoYbG3p7gqUbys0gw7cTWAlkPzs2N7IIdBPtTjnhNJS8QRjdaEP9yqH9YwPQBu2cQ
 9e9HCCK81lhJn101XASi/qS8kb2g9V8Nb/5ALaUMJv/bTvuZ6R+BO+B98Drd2oXOXy/N
 DM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108613; x=1796713413;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CD/1IZaxNRg6ggCnIa3JVqhj0F2GsvaFcDumkB/Qj6w=;
 b=erBIPr4+2jCcEYjLRkYVZMVL/lEXR1yAMHr6KbOUDMXuiJkwx0uQVcN4knziNVd0v3
 bN41qFpKkEE4wfTewrYEz59siK9AnEZJQ6d6Ey+r+3FXjxEfzY1VaHOFih2awC4a+Oxd
 855WKlUWqiyX0cC6rInZTYwByWZL1RiT7WYzm7derO2TpuhOS/TrMKGTeKQ64aim2bq+
 28bM13bbqaRVAhL0WnRIeiLK/cLMZs5copona5da84bsnhm4sh4cNFNKlvOJ571ECSne
 G+7BVSgjYuKbHYua6rtjI8NeJnNaz8ZAyp7UEYimo2JdQsJ1b0RMbdo2HVzVrqqWVJPZ
 sBKA==
X-Gm-Message-State: APuU4Z/SYx382EjzxW8P1cLbTmHtktpI4f9FFtc5/Jzhf7+P0yUgX8FM
 18gTfOZioy8mvnVGWmWOK7wqYq6NiFZ/zDWmHh95muVFjCXSxRHR4IZLASHk1rga7iQfihn5g+Z
 zMGt/hlsYmZdIesh0dg6o47l880Zq+kc=
X-Gm-Gg: AZFdTZfXesgx3RpSO3O8xU8H++wwkKeXomKXWSXjuCdqfxt+4RHz5WDD+LlGjMBgoxM
 CiZqUVsipN+YN4KmL7Nn2m1kZCKiqmK6lYqL+8E00MpBym0Im3FSnSqD5rI8+YsPNMYt7WInTXn
 bIV3D5mZeDyAtpFOxKbdhskNz6OrkZ3apu6WMsku9qUyLkYMxnmbhLYbitaTRnTOjkYhDMvzGb0
 pBOjjhFXEPxTnt7KkXd4cGz6En62+ljY/LF0+dhSH//k9AL/nXdlsuAp+L/Ea0qVA6lMzY9mCu0
 wkZ1rYDhlOxK34c3gYUHllY+/4xy0WSSJ6Dzn1126VNqFfgL/vWjzSf4fE4SPHhFsw96idmZrqH
 BwEiucJaIRNpo7O5SYm6lsvHv4sIyObQkZmXNleHrVdohWu8+PEL2LEnZpMjYsjjsDFJKWO0=
X-Received: by 2002:a05:690e:4012:b0:67e:4603:e7cc with SMTP id
 956f58d0204a3-67e4603ecf7mr9821458d50.44.1796108613390; Mon, 30 Nov 2026
 23:03:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-9-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-9-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:03:20 +0800
X-Gm-Features: Aa3M54rcrVY4CUDT_uX44nAP0jdAp5ASEfMtc0BRMzY0qL6f3N39wtDxZBmKf74
Message-ID: <CAEUhbmU4yJuV7EchGAouhr9gH6UQ_pR+3HqrTJA0xX0pfMGRWw@mail.gmail.com>
Subject: Re: [PATCH 9/9] hw/scsi/vmw_pvscsi: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12b.google.com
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

On Mon, Nov 30, 2026 at 1:15=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/vmw_pvscsi.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


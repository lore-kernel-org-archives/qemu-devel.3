Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C4F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpMOFcuT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOFC-0000iD-Er; Tue, 01 Dec 2026 08:50:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFA-0000ZM-86
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:50:04 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOF8-00070U-N6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:50:03 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67db6d4054eso13102835d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:50:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133002; cv=none;
 d=google.com; s=arc-20260327;
 b=f4ZCw3eCjMJEUTi73aXDLvguZvHXJ0BFH1jkbhtJtJ+qygpOEYru3vEB+UYlBKXj4n
 cq26316u9bi0rUQd7cgZhlz3ypEcsE0UoW4GdJUgrZVr306XcXB4FEMIOcmaT7w9dXLm
 2MZa2rNVg3+D6HPDmvNKkHkhibXdvfYBFogRlbJuy56szoTZJj1RbwQLNr0DpQbJwi9F
 or3PuCvtNSB6YjQhqUNWnuhwj3g3xpZ1KJZ+Aq5tcMRfNB+GmGC8NFVkEU0VVli2yZDa
 uOiCxQlkja6dMQrz+6pKHXVFShDZk/CmGTR4xZp25GMo9taPH/1BEKZTnriCIi4FLS8n
 v9kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=j04Jqu+G7A8H40UL26Np3P+JFuCWFsAUwwL367Df6lk=;
 fh=H06K0i/MXxLMPCVr4ijxuFWIE/Z/xqrZ7ZhKDmviGyo=;
 b=fqSrfzxsCxfpZlk+zJn/4X42HiahqZdK76B0Vk9CknHTOR8yG/8ZtbUZKXr/xa42o+
 mQM1EmVYCsxk4E7ep0Pk03c5W2wcOgxjBg0tJQ3eRGQ44fILQ33pnXfMtKsUC6M0XbZx
 kGW+hCWR8jYPE0Cv8bB7KHJmuFu9CMgzMg6fZcbp0INErc2wEK7ml/LWwzocw/sgNa+Z
 tefcHLCdZVs60nO7uYHofSXdUZ52UlGZgQntZlXcf/Uwote6tgvMUIEDxY+srdl6i1Qj
 V0gOkjJbeaEOXozVpThBOAxUpwqHwxpDHblC8v4Z2UuGNxg10v44Q5XL1yjuAFaWTG9M
 kFWw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133002; x=1796737802; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j04Jqu+G7A8H40UL26Np3P+JFuCWFsAUwwL367Df6lk=;
 b=FpMOFcuTPEams0AgfU1YYxaS29gwVPk3P8cabfwngd9xNw1D+gVxth+NGVvPcthV80
 AZlsktIq/YqOjnMceyiu5Tx1tRirsQI+hUCDq/xCZNh87qihJtzRvzDs/3D4JPugD2CZ
 PXE3St0N3eFIizcGiyiktVFByPFxkiswMkLwr8Qtb+FNZow/Ak8pUUrXfGphHC3UJ3gZ
 9oTdNpVEDZI/H4TH/4dINMUJgG0NUBafcMHr4TsLgdzWrCmxqZIC/aO2H7qxd3k2ciLK
 Cz8kHCAwWeEPGz97HPkdPNZijThy4WpzWslys2bM81jhNWZxThARxhlAm3RNyjRs3/LP
 EyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133002; x=1796737802;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j04Jqu+G7A8H40UL26Np3P+JFuCWFsAUwwL367Df6lk=;
 b=wAgruxaHULTqc6/noKoLDeuzd6rghwBhH/9WFbOnqiulRLCrlkpfMAvLOAN4AttjsT
 rfl12qfAlb/YsMencA12KB2F3XVepA/lq9m0GsLeIazgyBusaGYw8THHKvgtYDsTj76/
 dgiXl4pg6ow+96Jqsq+V+ENSL3PmR+Qkd9httxZxKCwFhKHvTdYhS07Ddj+XYyi0wET+
 Yg9O5wdR0Ltxdmz4vNnO825KsPGGFTOsIM2ahXsd8nZ4ZmfR6rNgwOJey3ba4drpQtVD
 Eqj2eRHMqwbzsAq5/MFZJ0MzfoJSDq5P2ppzznXZep2IfkcJtViU0Yd50JITh/OTiEmA
 wJOA==
X-Gm-Message-State: APuU4Z9GQgXulGQ6vtgKgN5bUPmbPdIAvcnIi1YC6JCrXqC2Bvm647qW
 j+P56b79ya/BtV7LQr45ul4kFS7jUcXuYYR+EusUEJbx3rD3kFvK/403Zq5u4udq7im9jMiZaK9
 UmULP4T/l/lyA17MSYEM7uwgZ17da6MI=
X-Gm-Gg: AZFdTZfcLeN26LgqsAn3AsmkkNv4P6MLZ7kres92QvbB7PM4CsaenQmgTOWlt0GeMPW
 RC4Clq/iBysaYPRYUn76P4DvxnfE8gswxvVnS3htFIm0k3gVJa20AGGMVYkdoxB4Xb/HAepvOjA
 USjtdpUergy3b0Gfho8ck6YkrsSxvPUtPfsw8odTh1VkDtZPShvXBCWY9as+AeHx7gnEv6LwEpZ
 bzZLSotAJhgvLOnGSPSlHoZbIjlbuwmNXF2GQoCUqz/vxu/iPDXWrSreE9A/UGa9+Fv2B5fRuJf
 af4lWb258LIrwYpKeRAgZTy80T5U1K4tws4yjrvCOQUEcURTIicKZZ+JNvGkghqQxcc2zgXgtsO
 YvjJIUno5JDO+645YPPVIwzuCNLkxrrRebU+Ts8cWcwDfaIraagXfGYPH4CksWjbTHMA=
X-Received: by 2002:a05:690e:479f:20b0:67c:1383:1d68 with SMTP id
 956f58d0204a3-67df4441ebfmr11079052d50.76.1796133001628; Tue, 01 Dec 2026
 05:50:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:49:49 +0800
X-Gm-Features: Aa3M54pKs_I3uGqeb2SlAmC5ob1KqMGn7wrmBZNIP-jXeJbakOUE2ep8ulePk-0
Message-ID: <CAEUhbmWy6QfJRJM4cBF3P42-mUxAqEDESwEYG_ace9ysw64YyA@mail.gmail.com>
Subject: Re: [PATCH 08/11] hw/usb/hcd-xhci-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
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

On Tue, Dec 1, 2026 at 4:08=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> xhci_sysbus_reset_hold(), keeping xhci_sysbus_reset() for external caller=
s.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-xhci-sysbus.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>


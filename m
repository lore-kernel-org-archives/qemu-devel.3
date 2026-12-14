Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10199606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EQeYhbdL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=afy1iZHb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd32e-0001CG-0l; Mon, 14 Dec 2026 05:12:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xd32Y-00019B-3x
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 05:12:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xd32V-0007OK-QV
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 05:12:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797243133;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mgh1YShTrgZSetSv7hCnOmHYPSLRK4wEHO7T9k7zfK4=;
 b=EQeYhbdLO4iZ7yLQxkinRgUanwqFBXjnUmTcxTorM494LIxNo+gXfBKqhInb+8jy+Bf1y3
 4ysXXU2cKfkB7weoWpfhkPEL3t231lFuH/doJ0G73Sn87mvt9z4BNbzgiqUFpfuhdiBtQ9
 8gJi/Np5vvoepYehpnhPSOM3dBAo8Eo=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-yBNAtpppNdqJfjm0OQhxPA-1; Mon, 14 Dec 2026 10:12:11 +0000
X-MC-Unique: yBNAtpppNdqJfjm0OQhxPA-1
X-Mimecast-MFC-AGG-ID: yBNAtpppNdqJfjm0OQhxPA_1797243130
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso32795655e9.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 02:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797243130; x=1797847930; darn=nongnu.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mgh1YShTrgZSetSv7hCnOmHYPSLRK4wEHO7T9k7zfK4=;
 b=afy1iZHb23M4IrcIEyEvun2sSY6WjJLA0K8sjA50hkPnMHVUj/c1BMiw4Z1HC84LrJ
 HpGhVdXFGSLQXsMyB6+Xdtgo8afZkkpbEPKomHa8qAhIuY9tazZMPbnZHr/tpU9E3QEr
 RDSn/zPEL46+UyCpxcFgv3GSitWrGVgw6Yc1JjWbQMUEuNOu7R+j7//sYIeTdhST0BjL
 2falFSPMBVihaskjI8Xi2zgpELbAoFyTWE9HhRXzpArZoVVe64rEU8GmfEeM1JKxJjPW
 XO4qqrLhG26wtBy0E2wEDiYgk/dMjKp2yJw3bZln5WenmJbOXglsQeDfC3QQzFk45o3t
 iIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243130; x=1797847930;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mgh1YShTrgZSetSv7hCnOmHYPSLRK4wEHO7T9k7zfK4=;
 b=dNvSMVo+8JJYs9TS31sJhHJoEAndk8MrnrLMFo7VrJB29X2nGkQFJVlB48JDYxYvxk
 jfnmlAmaF1poN+dOwxbSK1AcEPUIdZrzs9C/cqfpamBFg21w1K0wm6/I2wZCYT7D2vf6
 +q/6gBi+uBhjAMKPCGFKx+fL+Z7+UYMAvylOkfuzJSsm3ZUACBggC0VNaizhseSqF56A
 cSGIEqNmVGS3jaRlJcc6oxptjmN6mdf541vhBKBDOu+rwhXHC7XPXDmuPsiqGWD8UXhe
 spZRJWGyxBohs9Xx5Im4aTPly2/BFLGOfCTefdh78AToB+S8F+quCm0ML341rSvWcVnG
 NhMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGqaahKfwn6eKYsbwcabCMyphyexuJBEmIjypMjlgmwa+pGsOsDU2JUgTyFMVmNJbsA/ctEM5rnICZr@nongnu.org
X-Gm-Message-State: APuU4Z9WR5vhNNuUQVFzwiwQubs3QgS+0JIkRu8/yn01tkKDel5ILF77
 zMVg4+PlAMDD1AEzyyqh2h4Ox22A4uEyBF/6ul48KBpFLGXDW9QiQwXV2TQJYReBcv/nT/UVVxC
 CT+SrVooYOyogyGDT3n2Jfu1/ltX6ixpzu7h/PcbpLGGKIrgjKR5DJJfc
X-Gm-Gg: AZFdTZcDlu+VehrxpsZZZSAU15KoJi0sC36HUMSC4/d2wJJ6zwlIVYXu4FLc4mKc6zK
 nDgCWqegMSysJoAlSH48lMyN3gwh6U35bf+0V2zZbK3d+vJdKQ6HA8vLUXQnbJTyZfAHzDTdWNd
 udYw5eKKg61gyNgsOvzElquZdSgSg7calfiGR6IwXVr5iQCOTfg9ezkpE3N/PH0rjWZBEa1majd
 dDxt2EEoEerBakCvUgioAjAVLPSooxwhgykGZNr5VykMMof0ANkpScakREP48E266oCVkhXZ3ql
 lbDnpDNjQvoAaJ1inx+FzoNQJp93AITBYSjbTOE2haQOZw6TGIPoFU2fNGnRPYcN+36mtWf0N7+
 zDna25sF8zTDjjLHn3KwiQj0NCJBMEi1vftEfkWKXP3Mxtg==
X-Received: by 2002:a05:600c:a205:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bc38f27151mr60695685e9.12.1797243130041; 
 Mon, 14 Dec 2026 02:12:10 -0800 (PST)
X-Received: by 2002:a05:600c:a205:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bc38f27151mr60695515e9.12.1797243129622; 
 Mon, 14 Dec 2026 02:12:09 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd83021f3bsm65502045e9.1.2026.12.14.02.12.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 02:12:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 11:12:08 +0100
Message-Id: <DNKDIN291LYV.1KC6IYLU84TNI@redhat.com>
Subject: Re: [PATCH 4/9] hw/usb/dev-mtp: Handle invalid characters in
 utf16_to_str()
From: "Tommaso Califano" <tcalifano@redhat.com>
To: "Bernhard Beschow" <shentey@gmail.com>, <qemu-devel@nongnu.org>,
 "Tommaso Califano" <tcalifano@redhat.com>
Cc: "Markus Armbruster" <armbru@redhat.com>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Junjie Cao" <junjie.cao@linux.dev>,
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 <qemu-stable@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261112174907.158825-1-tcalifano@redhat.com>
 <20261112174907.158825-5-tcalifano@redhat.com>
 <7EBA2C14-1763-4E12-9232-0CE8A9BB9915@gmail.com>
In-Reply-To: <7EBA2C14-1763-4E12-9232-0CE8A9BB9915@gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 12, 2026 at 4:54 PM CET, Bernhard Beschow wrote:
>
>
> Am 12. November 2026 17:49:01 UTC schrieb Tommaso Califano <tcalifano@red=
hat.com>:
>>wcstombs(NULL, wstr, 0) returns (size_t)-1 when the string contains a
>>character that cannot be converted. The return value was not checked, so
>>dlen + 1 wrapped to 0, g_malloc(0) returned NULL, and
>>usb_mtp_write_metadata() dereferenced it in strchr().
>>
>>Use size_t, return NULL on conversion failure, and reject the
>>filename in usb_mtp_write_metadata() when that happens.
>>
>>Cc: qemu-stable@nongnu.org
>>Fixes: 6de02a13232a ("usb-mtp: fix utf16_to_str")
>>Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4529
>>Suggested-by: Hui Peng <https://gitlab.com/benquike>
>>Signed-off-by: Tommaso Califano <tcalifano@redhat.com>
>>---
>> hw/usb/dev-mtp.c | 15 ++++++++++-----
>> 1 file changed, 10 insertions(+), 5 deletions(-)
>>
>>diff --git a/hw/usb/dev-mtp.c b/hw/usb/dev-mtp.c
>>index 1a26f681ce..7233470558 100644
>>--- a/hw/usb/dev-mtp.c
>>+++ b/hw/usb/dev-mtp.c
>>@@ -1563,7 +1563,8 @@ static void usb_mtp_cancel_packet(USBDevice *dev, U=
SBPacket *p)
>> static char *utf16_to_str(uint8_t len, uint8_t *str16)
>
> Rather than implementing this function ourselves, can ww drop it entirely=
 and use g_utf16_to_utf8() directly instead?
>
> Best regards,
> Bernhard
>

From my understanding, g_utf16_to_utf8() does no endianness conversion
of its own; it expects the gunichar2 input to already be in native
(host) endianness. MTP strings on the wire, however, are little-endian
by protocol definition. The wrapper re-reads each code unit with
lduw_le_p() to normalize the byte order, so the conversion works on both
little and big-endian hosts.

FYI, there is already a V2 of this series:
https://lore.kernel.org/all/20261126154959.81769-1-tcalifano@redhat.com/

Best regards,
Tommaso


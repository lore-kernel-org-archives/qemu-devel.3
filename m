Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75EF606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jablonski.xyz header.i=@jablonski.xyz header.a=rsa-sha256 header.s=fm2 header.b=Ut+/e3CU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=k4saQN//
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2qi-0000bY-JP; Mon, 30 Nov 2026 09:59:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chad@jablonski.xyz>)
 id 1xY2qg-0000Xr-Ko
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:59:22 -0500
Received: from fhigh-a6-smtp.messagingengine.com ([103.168.172.157])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chad@jablonski.xyz>)
 id 1xY2qf-0007uK-6k
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:59:22 -0500
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 219181400938
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:59:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 09:59:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jablonski.xyz;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm2;
 t=1796050759; x=1796137159; bh=gVpeb8rgxbux+U2z0zFlIND9BS1ulHJv
 q4JN1roL0bs=; b=Ut+/e3CUUe+XqZaTvDX30ilqRuuu3P5MJz1AB8dVubZf8rgm
 vgg8B0r7EZOug3i/AUFn2LrdwgQvjOM67fI/E7apmEaG0ClGOZ/XhgfSeyuovV1B
 vIan51B/70ZqC8cInMK4npV2YHjBpPngZQSqRTNvXfA1iBnHkX8TGmFZkN7eOCdI
 TpZz+/LFL+pDcDanvrU6iNs4etDKOxlematL7VxGiH3iI/pbG/fPE9x69KMFnZxC
 OV0iNS9U9S3qXHUNzrHiiUlbtCxU9LxVIAZUZU80rk/1s5IFcMeM9ZhuIXH7Hvl8
 aF9wZlWJKVqK3Kg4vl3w+8r4vvh2YxM1gVnwCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796050759; x=
 1796137159; bh=gVpeb8rgxbux+U2z0zFlIND9BS1ulHJvq4JN1roL0bs=; b=k
 4saQN//iTEGuWvvk8Cci90+xm7o2HzXHUqX/6lAJx1QRTK1hVlUzH5H4dx9Ta9E+
 WP67le6lgckium67+vV/w4djTwdNKq81dxno5BOYLxZu9fQ5VarmYPuJZezGXWLn
 EHfkujcTwT9Iu/A1Zw4kNeMSmk0wIqdCuXi+cNyh7zQj/SqQiKOrm3kQtnSOGFaO
 gxQNLk+zcCXDw6mfmONyp9IcvgjnQOcmHkwPuOonvI8ECLcZx+ueQK1r93nomhcB
 9XD/VBK0GXRuq1bmOnkjtcyCnEj9JcpO+k51tVjEHdpSkOpDNCssIf/zp9xvAljT
 OtlID6hhCgjZNeMczm1AQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jablonski.xyz a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796050759; d=jablonski.xyz;
 mf=PGNoYWRAamFibG9uc2tpLnh5ej4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm2:rsa-sha256:e7j0eWsco7191W7y4cEXnEGbnNDstCfwE/gvEiamLlBCN9z
 C7Bc5mKxnpHgIdgXMYghWwcvv4DHmV5iULd5lMDQQfpxlhjlP4uLkReOuRRwEcS4
 FwOXRYHFa78LuCTEH3FJJs69UQ1IT5PSH42lnIt/Rr/vY64PQBtYK0e6htdHb8fa
 kGXn0hqAJZk+5+sAZxKDJbvn7emCs64i3Z0KvfJp3g39Y3Oyi0aTP7EgdXjupn45
 iKTLalE5d52gtFqoG14kxt0G8g3RUlPXTGbjf0ku/yHWtSExqk86cgGgZF9Gmt2v
 1hgKKfuoR6YEMlg0rlPF9Hlfvvd4c//EF2p5HdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:WuSn8S2HjsS42Xk4CF85wtNdCzu3D1CLE56eC93dywY=:gVpeb8rgxbux+U2z0zFlIND9BS1ulHJvq4JN1roL0bs=;
X-ME-Sender: <xms:Ro8NazdRIE8ZdbZSNJXT4gezuFt-SeB2-Dkc0mfkLlkDuOSqWfMvFg>
 <xme:Ro8NawO_nK0rKg3VLw1gqzcfnKYEICGoF81hjHB8UlcjjI7J6PLqztmk-IP6TSmE8
 synVpfCQ3UC0RryCO0WTAZaacEy-E0TBVUNLePx4gWmkEFKXfMUNaI>
X-ME-Received: <xmr:Ro8NaxgUCN6cxph5vFvc-cl-boJgab0X3qsZhaq40VXbf2KWBlY0U-pZIA>
X-ME-Proxy-Cause: dmFkZTGgBj6vUO9zipmMHR7blQYgGUcr2d/t2VkkxS2s9IaTfqTiPLHLTk/f8YbYKVSdQJ
 wPlL2BihSsvcuolEadNYQlF4oruekWdnFKvUSqVJCjXZM5uxUIMTfvVYtXm0XrLnDa2tWL
 k2VoitVBbaKomRcZQOXIhn4B1wa9AbAf64yu7ZWc/FpIl4w0YPFAw63yUqI0edQ65KEln0
 Qjqe5UmxFhdVbRQ4r/keDqBTdZ9tQUckr6entgrOQxIDlFsCZObEheBh56g7sHLCrhsNKA
 5juOx5wfuw8rQP9IGQVTc1jOLVbQVoipXWmY4pHBBWG+Li6BwVxMbV89ASL6PiSt1u5KdI
 sIEAFC707zdeA2Y1aA4ozacI0VM8x6FBSW2ohdVY05AQMJYVAvb+FNIG6ahhpU9EMspH0W
 MqSRN/zW4yEN2qMuG94mezjvLcOFlhyBlzBETkJes3fVNwjZL+OIL8zGzAsfDr+k4LXhbq
 zZWUP+1trO3Uq3gORqyOeYMLKqqWX+aAMuJV+dH2RXncyyprdGCmXxZuEBgICd9ze1280o
 2tI0euobFWovcdVia5a1UaZWtgj8wQICr1R9x0ov8RCFIKU5Pt/BLNl2rS1m+4o7yyE3eK
 Q+pVOVy26kYWnhlS2sBNkpl6z5q7C9Bt+MgLsiuzPB6uOPv5r5xTIG0uPuAA
X-ME-Proxy: <xmx:Ro8Naz0svvq2xS34yAY8-zcz7g3YqMKShGAQ2YuQh7wBuz_4fZKYUw>
 <xmx:Ro8Na7jZNPo-XBFpFckk3uLG6kIvLgMwK00YZZ1mPQZJbRc-hY4GxA>
 <xmx:Ro8NazdRUpjmmru4AEx9OWheT6YNBIOTYZI88aJrNLwZRFKZNh5ZLQ>
 <xmx:Ro8Na-kRo-hFa6UJLcF_WnXt7U03oCn0cB2Gy7A8B0jOO4gGEtldAg>
 <xmx:R48Na1kJs8oRCnQ0klqIPw5fv3Ro3vPBy7S81E-eSkgG6t9QuJsUR3Ma>
Feedback-ID: ib26944c1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 09:59:17 -0500 (EST)
Received: from localhost (chomposaur [local])
 by chomposaur (OpenSMTPD) with ESMTPA id ed03fbb4;
 Mon, 30 Nov 2026 14:59:16 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 09:59:16 -0500
Message-Id: <DN8MUV5AMBHQ.10G9TS7MDKONA@jablonski.xyz>
Cc: <qemu-devel@nongnu.org>,
 <qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org>
Subject: Re: [PATCH 1/9] ati-vga: r100 scissor dimensions are exclusive
From: "Chad Jablonski" <chad@jablonski.xyz>
To: "BALATON Zoltan" <balaton@eik.bme.hu>, "Chad Jablonski"
 <chad@jablonski.xyz>
X-Mailer: aerc 0.22.0
References: <20260719161536.774061-1-chad@jablonski.xyz>
 <20260719161536.774061-2-chad@jablonski.xyz>
 <1e2c5195-f961-9b81-3380-966d293f068c@eik.bme.hu>
In-Reply-To: <1e2c5195-f961-9b81-3380-966d293f068c@eik.bme.hu>
Received-SPF: pass client-ip=103.168.172.157; envelope-from=chad@jablonski.xyz;
 helo=fhigh-a6-smtp.messagingengine.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FROM_SUSPICIOUS_NTLD=0.499, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_PDS_OTHER_BAD_TLD=0.01,
 UNPARSEABLE_RELAY=0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>
> It would be a bit shorter to do the common part unconditionally then fix=
=20
> up the r128pro case like done elsewhere (i.e. just move the else branch=
=20
> before the if and change the if to add 1).
>

Changing this in v2.


Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8281606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=livius-net.20260707.gappssmtp.com header.i=@livius-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=r184hOjE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdm4G-0000Wl-9S; Wed, 16 Dec 2026 05:17:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ilg@livius.net>) id 1xdm41-0000Vr-Ie
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:16:51 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ilg@livius.net>) id 1xdm3z-0002lk-DM
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:16:49 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so1348854f8f.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=livius-net.20260707.gappssmtp.com; s=20260707; t=1797416204; x=1798021004;
 darn=nongnu.org; 
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=m6cn1o1milAAqmSLA+3ahqqa4vJ4CL6I+ncjD8BdXbk=;
 b=r184hOjEFqGJokOvQskpAbgJJrRokqw4SUmK1/jrbDQ/whfQzy01IUs5qOtvQd4Fap
 7tfrfOxO3kb8R6IAwM6vgIM3IzJ1atiJIranXZY9k59MyH1UOZ2ZXJPT9pgr3mK0TElI
 rFhskPmD+lIBf123++daOoCZMhvyHMH2E9WGq8VHZAVmbJkQ0ZV0oz4f1JEptKbX+yh2
 +8j2bxP2qoM2DHQdsd4uPQMJIhf7N1/oPTj0NXyKrCez2CVVraxXYq67CXRUUqASfFr8
 tzCiu9Wa57KyG254UZVZIMMCa7zGIXNPCHWBCeAMwvBZIUp8r/b/J9XrudvpXUeRuJ5c
 Jn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416204; x=1798021004;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m6cn1o1milAAqmSLA+3ahqqa4vJ4CL6I+ncjD8BdXbk=;
 b=r9pM+43ww2uYrv0gdNGbqZJaMV/HbUERlTX2xOZDduQOL/a0jIfI35/IOiH31UF9OI
 UPt3yF8cKFenYN6KRWvUFHcczB59+qeibNc2ucn+sjfEz1smuX4zKBSAqzXBgx/rve3b
 lEeSvX1zSmSiHSNbtPiWAeXM1MYazZqedXj8n74y5G04bkhhsGRP9aSzwmeQ/jQ7LI+R
 kysiVLankEA6RKb5uxF64kzMH+vSOqdyqhH7at0csc9Q3F1/FqxSsZR0lniDa45xIuqB
 LQs44LW5/PNuqdxfGs7vJLtbjiXziPi6nBzdZwPnHaC7Dbf85JOYcvjppPP8VCALd3IE
 6VDw==
X-Gm-Message-State: AB4q+uEO+Qtee+fxLL9fQgNZS58+yD6xZrAO9h3WV1OF+BSOh5oIwDWL
 SokmNGmujJRHAGr1S2pdlVzG2RoIieu3p4lv+c5tTj9ryjb0Syqhs51KVnRSQf73y7ndZkSWSEp
 2zvRIuXY=
X-Gm-Gg: AZFdTZeTjTt1JHF0b4yjN1o52xfJB3UvaDk3OTa+vmvcKGHgzRriR6X/A/4Wffd+E8W
 RutqEMxTIkwxTWbXGQsBRrsD88tAMeI3ZkFZd8NSjWE4//k7qeZfsBD1CynDdHEMltYJbOFFDgH
 RxP11oQljZgDSpIpb7+ML7Idz7Rkf8AuT+RN1w+lXXgROXL7NIWNoquybtPBAdBX/z3G53zMNeb
 kwqac28luA/J9XXpBiuytsuaMEi60LnL09RFSeE7GAU8p+3Ln9MyMX/oeK6LEzRgncDXCEBou2w
 P8LQL859Z3NJvQW8ewvzd4H8JvesZc80+926CrFbQQ7/LXDJ9O9GSekknQkICn+xo66CxPQSaml
 08ult83LIu+wP/4byRe/qnRZp4sPDTebxPU77qPpEf5qR8bt8KkHO1KTqnbTaKaz3oeuNj1jQ0K
 mCL7N0b2BwsUO4C1pSCWkCH80T+lo6l4k0dFx7jp4mlbRziYhz+FH39QfP2FNsKfNK1fJRkXByE
 hZA3JQQRS6zh4zZ0CXf8ZG4C4Jbv5Zn/SkkyX+o4M5jlnNDHy0uEuHzt/HS2YOoKa58Ac+vCWYA
 TXMcKTVyHFExpEs0I84K+ZUbi7h9lhTFtodhzmWVksSz9mTr7nN6aQO3YdcA1Qv8M7WPLM9DHGN
 H
X-Received: by 2002:a05:6000:2087:b0:4e4:5e8c:5270 with SMTP id
 ffacd0b85a97d-4ea7fc2c8e2mr3017700f8f.45.1797416204260; 
 Wed, 16 Dec 2026 02:16:44 -0800 (PST)
Received: from smtpclient.apple ([5.12.108.79])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c6a1sm4711369f8f.23.2026.12.16.02.16.43
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:16:44 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Re: Cortex-M0+ and mps2-an383 emulation?
From: Liviu Ionescu <ilg@livius.net>
In-Reply-To: <0D8720DA-B932-41B0-B1CD-3853AF4F74FF@unpredictable.fr>
Date: Wed, 16 Dec 2026 12:16:32 +0200
Cc: QEMU Developers <qemu-devel@nongnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <B6AA43F7-FF20-48FF-B2AD-B00D70E6D15E@livius.net>
References: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net>
 <0D8720DA-B932-41B0-B1CD-3853AF4F74FF@unpredictable.fr>
To: Mohamed Mediouni <mohamed@unpredictable.fr>
X-Mailer: Apple Mail (2.3826.700.81.1.11)
Received-SPF: none client-ip=2a00:1450:4864:20::42a;
 envelope-from=ilg@livius.net; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16 Dec 2026, at 11:56, Mohamed Mediouni <mohamed@unpredictable.fr> =
wrote:
>=20
> ... look at the patches in the list for=20
> the RP204

you mean these one?

- =
https://patchew.org/QEMU/20260906194438.93046-1-gilles.grimaud@univ-lille.=
fr/

apparently there were some issues with them and I don't know if they are =
still actively supported.

> mps2-an383 support would be welcome too.

ok.


regards,

Liviu



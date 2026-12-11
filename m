Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E0D606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXWbrTIJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc3ii-00073v-4R; Fri, 11 Dec 2026 11:43:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc3if-00072X-H0
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 11:43:41 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc3id-00079Y-RO
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 11:43:41 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so142948466b.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 08:43:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007418; cv=none;
 d=google.com; s=arc-20260327;
 b=M59snwrPyn0Dks2yHbF7PU0w2iiwDqCVF9iYqzDdBhARYte2Lq9i34UyN5oPPOJSXl
 TNPrunGEYcPpVjvovWRR9zGD9IO+WkV3DvhVNkC0T9anL7pkPRamO/L9dqHdfp9KtqfI
 x2cvhTpJ9ZZCDe90laXXR1cBaCra+M7dcf5MaXdw1WtUxbZBK8coBODlfrr3IvjoGx96
 +tVVHz5QsFew9P5Z61ZRvaG48vEhXdQpKNPWlkIcVobNz3G3Y5ePzXSxAk8k6wCgdvRe
 g3MN2Zu0JaIBxClLefdeRZlMt8tFCh4/n3fsjmcGR5W/bqHjhLTNgYZ9NkW9FLtk3Ect
 9RCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IWbgq6h0oQo/S5n+GZJ+vDA0f+CH3U3ZKcoQnGfRVTs=;
 fh=VqX3DAKHx4LY24Xkzxjbhuc5WB4ft+6CjS7sU0xb9HA=;
 b=UBywZYmePaihrQMPHWQbQqHrnAevE36Ni6uzAIWP29+KJvW69l36hvBjeEuCZQxgl4
 aGUUAQDOMic8lCONoVHkxL/rIIBRQhG5AModVFBxR3w+2Icn3P1k7syjqPhWqAOvwzIU
 V0ibtDX//JesS+oAcg89HHQ3wayCe4ExXw4XVdflD5qV69L9g0nqV5R8J/iNudy5jf+Y
 ngYWOQ7S3ZenY9+LE89WVSQcoyE1NTI1LVxcqPV7b3HViHrhKsfMKzHHXCNLuXaehOYx
 10gixWrwyjtEzpk8G7PrbOZLFj7r1YYlQ1EZjsWHF7jHOjlpIL515ZFUM0VjzJZaSX64
 vr6A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797007418; x=1797612218; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IWbgq6h0oQo/S5n+GZJ+vDA0f+CH3U3ZKcoQnGfRVTs=;
 b=oXWbrTIJNxZN4FynBloVbN7baA7D1qc5VdgrZRuZ4WAdkRrltXhS2Qhr2VsaO4fIUF
 Esxusg4LLtG4ud6Uv1DvRrqocnKhPWtVkIdeHGoB6vqb0gmXH1ty9ejYTHQICw1LY3GH
 Zh8LCJdIDiU2MVyIPbg4cLb8ByZhU7e7A4AaJQ0niXtkd02151dgsWTfB3te0KqvYC6x
 5DwJ8TFX1GOhmQzKyacEtszFUSk1XKwpQoI32PUAJMNBuzBWIms5pbOH4DxdDs2Anzka
 WunagMhqRa7EBCfVuiVPL/4H/dzEvmV1sEO5RRH8wsVN1GmnfCLH3XWSPmvPdGMFoMoS
 1mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797007418; x=1797612218;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IWbgq6h0oQo/S5n+GZJ+vDA0f+CH3U3ZKcoQnGfRVTs=;
 b=lIpt5PAi/agQS5t460vC66xGOCCUpX7Rvh76WdJg+ma2Ie9LS7Z2FbBCY3w0YM1qi3
 C76v4AqzPjeqSXsru2ocI3w6p9r+EfVjv04LGJg1+4vv0/0GEV9NcqPNcz8NVZvBpQXY
 WpF18Qyz4zpXZ7o23+xcJ+6ybth/YVA1ZCfGCIpbItaG01f88mEpTAQiNWuYoCi58qvh
 Fg56L11ZjoldzvfTS0okD5cbG+3h4cVEWXmK8BtSwK7Hi8ZgYKap+/6xZSDfdiKJHlu/
 /rlekJlR2eXM8H1XWl45A3jOJzDcQ/VaDqeqkwSBpHEw+nG8sldcS/cY1L00c4SHtfqq
 LgcA==
X-Gm-Message-State: AB4q+uHDC9Aznljl0XW8u93We0Y0JjgFt3MUFYozolOQlCZLQGIS8Y/y
 Z01DnGsJ6mILtpxE5rbmJENesNHyL99f1ulNQobpGJ3fVIR4Mo67VYUxm80zLJpxEO1KjLXU+mG
 i1zX6WHkE6MMq5SNFJ7H6DkdsyvAhsr4=
X-Gm-Gg: AZFdTZfiikgkxwyiJ9JXK9b3paE2OQijU4d6aITCF7Z9OOox7GgTpSQGrGjtfldms0d
 x/19zJnqa0SmVU0OCeOWO0Z9wNRy6kWR+WCErdU4z0wgUqZO4+GogK6SiLgkSuVlh1Kb2R4vKww
 rZTjZeKRkzyuj4bYSPwjPdrt2Pdt3lWyme6XcsLB6OTkmRlK4ZZAdkG5zjYFus8l8SREVbaZ/mV
 wH/js6ikvsyUJs4fA7aR2ZbtvNQOgQmbOfG5g5qJsObqGI2yECw432Tc+9dXMd3tIz+2iaIyJwH
 O+uiqVtQg1NZhOP6lo4SUkWPkPXgyfTyQyzxrNiQKQlFf7qDqXxV3Zd3rDthdHgohc4c9mvvmxQ
 0dS0wOeHoousM8eH1iNggZad981F2bE+LWUfrtm7348qFIvf4BOhkvKNO/tXCm6AddnSUv0yC3H
 nbDuQjUr0xRYoVJ/UR2XDr+KiEqc33Gr9JjOPt8QhfeDjfGNQ+AJurKQ==
X-Received: by 2002:a17:907:661f:b0:c55:9bbe:99d8 with SMTP id
 a640c23a62f3a-c55d12083d7mr225548366b.37.1797007417409; Fri, 11 Dec 2026
 08:43:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-25-berrange@redhat.com>
In-Reply-To: <20261211124026.1712681-25-berrange@redhat.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 10:43:24 -0600
X-Gm-Features: Aa3M54oLh893PNMRfNHXyLRfrHExLX4xOwpF0BIZVa6ulQIo06Me1-Y7JzfY7bM
Message-ID: <CAHDi9tr6NOB=q1F5b5u8n-MHj6mt_9nJ=4Q=MKkTCp59OQsDrQ@mail.gmail.com>
Subject: Re: [PATCH v2 24/48] hw/loongarch: rename the 'virt' machine to
 'loongarch-virt'
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Yonggang Luo <luoyonggang@gmail.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62c.google.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:40:02PM +0000, Daniel P. Berrang=C3=A9 wrote:
> @@ -1552,6 +1552,17 @@ static void virt_class_init(ObjectClass *oc, const=
 void *data)
>      static const char *const MACHINE_VER_SYM(aliases, virt, __VA_ARGS__)=
[] =3D \
>      { \
>          MACHINE_TYPE_NAME("virt"), \
> +        MACHINE_VER_TYPE_NAME("virt", __VA_ARGS__), \
> +        MACHINE_TYPE_NAME("m68k-virt"), \

Looks like a small copy-paste typo from the m68k patch here (or maybe it
shouldn't be in the alias list at all since loongarch-virt is already
the primary machine name).

> +        NULL, \
> +    }; \


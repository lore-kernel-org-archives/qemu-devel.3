Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24980606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXJUccmd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyKV-0004Wt-DC; Wed, 02 Dec 2026 23:21:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYyKT-0004WU-KK
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:21:57 -0500
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYyKR-0004KS-UU
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:21:57 -0500
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5c158c4c15fso669559e87.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:21:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271714; cv=none;
 d=google.com; s=arc-20260327;
 b=YVVvmFn/l6wL0dm6OjOOrD8PuPproVtQe3BXF0x26Pg8jY8IINQvuJRXHuFqAApaY7
 38OaKSphPlff7esFAW3i3cBRlYyutuyEwyOj+XgQlL+BiRAXRw30dHTuUUiulyeLHzgt
 caskt0sPIKRMdyY8BELnrFXvM6JPl+qgWHZInM4qo0x/nHe90uXUGR13gMO1IEidM4Ww
 IbQQjtnfGlNPT62J+kOQkcVLEkJMG+C+lRPJqmkla5l1VssOek6ehoqO5k8ZS8CV06xO
 VuoB3e5e29hBrjzfCSFN+E/NfeF4cVnJdWQ5VjhaSBzBcCXH1xopU9uyegcQVU8ts4ff
 33fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=xx0IhtUTfLqKTp6IVyjHnOCEKQ/PJpg0653sPWeHiZ8=;
 fh=XHR+KEFDEougUU+xwHLxqPhophgls131Y0ZSYLdlRV8=;
 b=nazhQhlgMAUIk2PclKXR8a9m8zGb25+VbgbiB+z11hTNsT5AkaRkUT5USTe+rMLkfU
 iAdqwIXHMACT4vZUgVPbeiEhtY8aEL2pTGEfJg7FJNKu2hsOXQ0Lc7kraitf5AbWr6uF
 P6qKWGNAB5DpTclm4wgRBngcj94m92//OTOfnxTXyRMxoAv4H1vvHuxhKEjE64Km+o+Y
 +GX/uT1DdLprSnBTGAixsTnOjyaDdIpb51Iw2rGUPN6WWk+q63OSPgQcTdkfT8NAca55
 B5Vi0xwLNqbU1AAXTjHN21C0txvhL2kqnT/7RHIZrqyV3+OjyTvYPl9t7jRmtQXnAlu9
 HTEA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796271714; x=1796876514; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xx0IhtUTfLqKTp6IVyjHnOCEKQ/PJpg0653sPWeHiZ8=;
 b=uXJUccmdo4mYXjoTdTaea8Z/Bc+zl59qSisw0RtkduT/OOFJuZShMTs9hYXUORi5DH
 jTiqSGwYi0+jgmeXZvcBWW5yBnCiXpOEW5nri3OgU3sCBcFzC0Ut4VtFAjBeHlRqXtW5
 EDoDnoczc/gsKG0fw9S5Pi06fhhh8JcmUKoOpm2PcsXDmUbJCZugzM5Wbz6zmgCcvgBn
 rnqS0SQQV/ZPCvzoIXEYtgcY0sOq5IdMvCNwy1NusgE5TxTVQ7fD+aB73+tmG4gzKCi6
 UBAeTfuu44Gv2OKvaat9v6sgq31VEjNpT9YQ42ol6MNwrUfbDpaJQU8YNwirhyflysCl
 RQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796271714; x=1796876514;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xx0IhtUTfLqKTp6IVyjHnOCEKQ/PJpg0653sPWeHiZ8=;
 b=KYO5X1iCiULczG/qMf8RHv8MD5P0h9t6bFQcu54s7iGjXD7yURAaLTz3XDfIkq/Y7V
 q7+FKVMTtasxxqggtMilaQivOdTaQ0HTxG5BvXgUMuy1R5C18kNZC9UsOsX6EDHIFRIM
 2MUl8gV4a9BUfD+J0iY+r2IUnYJul6gnx1/zW6dTZSHeSChH1qjmAOdqrw5arXrha/MW
 olbwiq/GUHbreErgWpzyKX/CaBGrsmWIZtu0FAipwO2MaiQ32cUmorOJoq80Y6xa8I8l
 xNTdh2tDyLs0uk85gWSly3lMhJqDnNEmjrBi0NTw8vlH5Dt67/PhKjmU/5GvfNLF/7vJ
 UB6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEezKHrDQTlrY/JFFLSfj18pokghAI+W0urpqsuBU0VFjKax3pCh74SJQIrEVyXyrIck8JkskUUUeOp@nongnu.org
X-Gm-Message-State: APuU4Z+yOY1FRjjvg3nHkNwKbimz9Sysndw++M4BwyfK+qc5Tibsoq7q
 YdHNJpm3aGyECnLRUOtxio6YC2y58vCLtN9IaxM0ZL5A8nsyMx0yShCnxdzeCJb8doNk68JYwia
 a+aqa7DIGtD/eVuA4p0whDsi5BsZ/bS0=
X-Gm-Gg: AZFdTZfzjCn1c8NyLG1Y/agATpIy+KhNHvS8jettJdKn+Pvr6bv/IWMDzjFC486MngA
 glRSmWUH8JOjZiv1yhF4Y7H/Yd8Y/5hkIp08bFL6qnFa54yrEasvmTvu59hKv0tm3ZHiRMyWlXh
 LVoBv6BtH6lS9NTVWFMeUmGAIteWE1vI0d4NCK0o9shCtu1pjkVI68A8hS10nuOvy06261aX5XN
 3OvMhBxy5D54Cc/tk/T4lYEbnqvmDcevX0AzD9f6oE8drFTQuOXbQJjgIi9zXnSU++F0WfGtfO0
 lKI3tpYidDbBSYE0tSwxhhPl646YKeZb9/FZP9afTG1MNFfTtQuUTlStMT+/wfBtFt0X65/YMFs
 rSRdPXDG8i/Ai5i+nD11TxzSEkFjYroXgIbU=
X-Received: by 2002:a05:6512:688e:10b0:5bf:d738:a5a9 with SMTP id
 2adb3069b0e04-5c3799c2ee5mr103143e87.22.1796271713888; Wed, 02 Dec 2026
 20:21:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-4836-cpu-host-error-v3-1-e8ebdbadc4e7@gmail.com>
 <aw_daboxUBSi-_KL@redhat.com>
 <CAFEAcA8-Ksb9zC6SHZECa3wDHKpWcBku+8AXCQNqJSkKuJ3QZA@mail.gmail.com>
In-Reply-To: <CAFEAcA8-Ksb9zC6SHZECa3wDHKpWcBku+8AXCQNqJSkKuJ3QZA@mail.gmail.com>
From: xmphyr <xmphyr@gmail.com>
Date: Wed, 2 Dec 2026 22:21:42 -0600
X-Gm-Features: Aa3M54rgoTUOnIoBZLBMavJ7TA8r_D64ei0Dhf9yCXnJ5_bwMQ202cSzwB6fWKc
Message-ID: <CA+hLWEGk+C6644HMTQFnNk0mi2JEPcPgxX5OoTvz102WabjReQ@mail.gmail.com>
Subject: Re: [PATCH v3] target/i386: make error message for -cpu host more
 informative
To: Peter Maydell <peter.maydell@linaro.org>
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=xmphyr@gmail.com; helo=mail-lf1-x12a.google.com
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> And either way we still have a problem that we were trying to avoid:
> the code needs to be updated for every new accelerator we add, and
> people forget to do that.
>
> We could either:
> (1) iterate through the TYPE_ACCEL objects and call a (new) method
>     on them to ask "does this accelerator support "-cpu host"
>     (that method would also be usable in accel_uses_host_cpuid())

If strictly trying to avoid the explicit use of any of the accelerators'
names, then printing the appropriate accelerators in the error message
might be more trouble than I am comfortable with. As far as I can tell,
the classes for each accelerator doesn't seem to let on whether or not
they are a hardware accelerator (in other words, supports "-cpu host").
There is this AccelClass.parent_class.properties field that I can't
investigate, if that's anything.

A potential idea would be to add a boolean to each of these accelerator
classes (e.g., kvm_accel_type) to indicate whether or not it is a
hardware accelerator. I'd be willing to do that, but that feels like poor
design and I'm not comfortable with QOM at all. I am open to learning,
though.

> (2) use a more generic error message that doesn't try to explicitly
>     list the other options required for "-cpu host" to work

So I may just go with this approach instead. I'd prefer not to, though.

---
Thanks,
Andrew Nguyen


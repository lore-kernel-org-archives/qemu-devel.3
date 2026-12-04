Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDCE606A330
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HwMU7s68
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSRJ-0003c6-DC; Fri, 04 Dec 2026 07:31:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZSRI-0003bv-H4
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:31:00 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZSRH-0000dI-1b
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:31:00 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so574601f8f.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 04:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796387456; x=1796992256; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ysfLFwk40D4zSvBHqU8uavKHklbCxsG628MPjS7LZVI=;
 b=HwMU7s68kZOl4K0kyRrYKekUMMe4q1jeS+HKSXjieN+uaepVmSv4R+SCV9KBWVFmVT
 e2v/kWyNBP4sWECtoWONhrf2+0NfuAPE6MB2gqu01XsvpWELHyn8X3Bl8lgggBbuIYsp
 kgwzGTqBhTKP+Cm2J+dPp5PyiwiZwYdaX9ehY1kSS0XwrlJIqCFV8eRt9vph6FAxKVh6
 nvXdxH4pb+O4ovHMIlzc2HcZMwLNk5EgUNTm26Q+E/HhJDT1feiKNXyJf7ElNDz2Gw6V
 SYWM/twCqyghVjuKxGiWWOz1CqNd7e86BXedpSk1RMtaql0PT9YdlnQ774eE6GO9O479
 DOZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796387456; x=1796992256;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ysfLFwk40D4zSvBHqU8uavKHklbCxsG628MPjS7LZVI=;
 b=hdzk6PACsE6w2WocKrXpzWdIrtn+G1ij02y7I5vWN7PqK12yhXZeOBPEFCmOE7Ldvz
 l1NaGj5l2bm2g3A5wj9EDN+nOdORpOojVf3IWxrtsTsxbhwUu4aWj6V3aHuAfxBaJVyQ
 34DtoeeG9Oqwzte7+bLIxHhRcKddcxq1OC9xMaRVmus8lWr6K+MuLQcSxWndpslS5ZH+
 uJwvjnthJPSTvgnFwgV5bxRCpldl3sTJmB6dEUpj4AW+NcLLVkMuDrOzIh7AOXXR3kpg
 5WvRt6SH2yJd0jlPe687XQF1EUSlJdn3rZcNBERqDGKO4cGcoyUqZhT6t7Re+iGAZX8K
 9pfw==
X-Gm-Message-State: APuU4Z+fnWiYYL8DyU7acxzuyXUCVy3cd41b09EsMFS/H6UM3N6Iuzr+
 96rmjB0QGZXclEUp3begs4Oc5pglrnwRAeM5I25CNGG3yYdSTzv7hWcMgTn5C6yLBBM=
X-Gm-Gg: AZFdTZfuTo6nRXXApgXkf0joCFBl7ih5IHSy4sd8/r+ryUXAK5ITQ17sgRlcpdXAEeK
 NP7oudOuWkTYr4olh+n8sYrsBzc3jOintiGtvcjT98wu1wQvGrwbzi5uRmCF3WgqJ8ij0F22IQ3
 VJTs7IFwxu8ndYseFU2RiprWRINYe50XXCWTlOMFVbLDbuwtCmNaKBouoiuH4v/EBXrf43N8NYF
 oUYHHanmEKuXOxQelBiyH97ztjWhcVh5OkErgmnZkxWA0W9jfnmZV8ZU0jLQ2TbD5Vgxqh+nLwd
 Ug3Fy9ne8Iwmv60PvCjTeLF8JEEfjaXDM6OSPM01UvNvz6HtYnWr3ZI4S1ac6oASDjq/Sfx2zkx
 lxKkPkrGfBgQDBO+Tl4Qq6p7sYqwzgl4h7xwK3WtIGrCvNNDCR82jjW6Hniav02MxIv9+WjG06D
 u9TW8cj7Cazp8BognF4le+FZM/JfRxRTqDhues+MaCXYKIa4JbtBL3Ew2NqIXuM+mAux0WqJfOi
 el0+wggjqgihqxVvLPKMa3SNkSc1ePc13JV6ZqF3XCh5ikHgYEA6XEkXlEUTWLVQQCrn7d0TPDb
 M9gZUfy3+N4ikictgLkbjlIXhVF8
X-Received: by 2002:a05:6000:4707:b0:48d:e61d:68da with SMTP id
 ffacd0b85a97d-4d1e7999126mr3765125f8f.20.1796387456333; 
 Fri, 04 Dec 2026 04:30:56 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f363b8sm5466769f8f.22.2026.12.04.04.30.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:30:55 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 96A435F8D7;
 Fri, 04 Dec 2026 12:30:54 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org,  Peter Maydell <peter.maydell@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>,  "Gonglei (Arei)"
 <arei.gonglei@huawei.com>
Subject: Re: [PATCH for-11.2] hw/virtio: don't mark virtio-crypto as secure
In-Reply-To: <20261204111126.798503-1-berrange@redhat.com> ("Daniel P.
 =?utf-8?Q?Berrang=C3=A9=22's?= message of "Fri, 4 Dec 2026 11:11:26 +0000")
References: <20261204111126.798503-1-berrange@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Fri, 04 Dec 2026 12:30:54 +0000
Message-ID: <87tsktxm69.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> This device was deprecated in aaf25b4ccc, and given the messaging
> in that deprecation, it is inappropriate to claim it is intended
> to provide a security boundary going forward.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


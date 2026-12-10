Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326A2606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BbD/5GHn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbhJg-0001ed-PO; Thu, 10 Dec 2026 11:48:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbhJd-0001dI-NM
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:48:21 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbhJc-0007JO-8m
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:48:21 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc20334795so119545e9.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796921298; x=1797526098; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Efh95hheRT9G0pLF9VZz2s3dku7sCtI629Qe4jwOlSM=;
 b=BbD/5GHnKEjizgo1j/x4+KpHK1Q5u/rE+7iyScflglcoPU0pHUdTXYAvpwNvA6ZVl9
 61jQkSJbBNn89/TlV+YB6uRDGMQD49hLIPnikmiJGZ5wnYYhEt+HAm1esGzP+iQBFVms
 e7/SeO/BY/gD19PIkvxFEJghm9TSfbpyi3BxM9HPEYeEO1ms7BvoxD00xBS6CkI16Vju
 Aw1iddDGHclDRTnZdUycT8nMnKNS+zgiFJ2JAp/fk/5rU44gSDCOPdjWkFnDS2Pl4ajP
 RNWV3+0Erg3MlfBTTKQfkWSC5s0bflsPfbhEcKaR5v5ihrdvgG5p77Vnnpmpuj1koVVI
 5NNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921298; x=1797526098;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Efh95hheRT9G0pLF9VZz2s3dku7sCtI629Qe4jwOlSM=;
 b=tqpJ2Ec5C19eIwgPYWiSdsRTIfFMRfn3uZrMDxhzxsv+nhf53BSzba6Bu0A0/uMh85
 iC763LgglHUlxQ2sadge3J0VJYbCy31Ek84v5Ovw+eFnVnXOpoess2Fv9w3sg78ZwuSO
 /uOINCf47WjG5O+VR0nW1foqy/sHhdP52IIZghBLC0oAId9FqrdJ4MhvXbZj1FS3KvEk
 rqvJuj+3eKlpjV2dSl7LGnCERt3vwfn298nRHNa8aOLS10QxyoESULy221x5uMUb7gY5
 wKns9hvLN2wXLyWlQ5UJQ+weMLPKEydXytZBwrKpGwPTuz4acrUhKtsI9QTQZinwfVe6
 9tGA==
X-Gm-Message-State: APuU4Z/SmtWHGq055JZW5KsGkzYZVRKKGjA4Cu1MVpj/nMhcw4BdfsQK
 uFebXbqvLCLi7JDxea9hhINLFRIXUAKIn1KQPmy4k1vJKwkwvjuisSXt4S/JqlbzfOY=
X-Gm-Gg: AZFdTZdECES29HLreU/3nMAraCPh8ov/vcei+j0Pc2D3/7vebqrqUo0lxuPFzLtHKFH
 gfpHCEDFZarOiWOHFkJuBMTbKC8BubHmOeTkeadjPqDakE/6oeN7ve+cWo236az+je4BmUzINQg
 tAgsoFZhecKbbG1CUKTP4hDF4SYF/kV/QiyohOHbp/aE+uQkusc072PFudXydTFYCleO62as94f
 PKz4mKgYlEYDS0Q8vOSXu/d9Q9+sgnEPojVBYbSy4DXyD+YYtb2M0QrKkmQvdP+Y315EV9N+gZO
 hw1JQGzekNeXLRH8ZXmuFnqyQM9lOfjqy4ScpFNIYM8sC7YX14roNXv3w8glsT30Rhq48MtzqtY
 DufSZ+PoG3L0zccR++CrlztrK1fmRKaZMXJj86pzTKBxdtLgbKy5uzURdTG7cgZOmKq3hXYmlxe
 S1Uw/XCv978ygNQhQ9KojwfcLGCYJralKdefxmH2d39mEyB23q7eQkPpTu2Zx2JGAuPUxBZ+aFw
 MdqdNJFF0hPJf5qfRXMXNQN1kfULOMLiFWGI/g4OkU7iA4Ah0HOUl2TWEs2Y6pMlhnMKumD4Et3
 3cNeHWjakwJ6jG48lIViL7/6MYoslQ==
X-Received: by 2002:a05:600c:a316:b0:49f:e8bf:8f9b with SMTP id
 5b1f17b1804b1-4bc0ecc4d55mr95178125e9.4.1796921298201; 
 Thu, 10 Dec 2026 08:48:18 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc26f4b195sm1517925e9.3.2026.12.10.08.48.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:48:17 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 7E37A5F87A;
 Thu, 10 Dec 2026 16:48:16 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: qemu-devel@nongnu.org,  Pierrick Bouvier
 <pierrick.bouvier@oss.qualcomm.com>,  Alexandre Iooss <erdnaxe@crans.org>
Subject: Re: [PATCH v2] tests/tcg/plugins: fix dangling key and free records
 in insn plugin
In-Reply-To: <20261210125145.181671-1-liguangshuo@mail.sdu.edu.cn> (Guangshuo
 Li's message of "Thu, 10 Dec 2026 20:51:44 +0800")
References: <20261210125145.181671-1-liguangshuo@mail.sdu.edu.cn>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Thu, 10 Dec 2026 16:48:16 +0000
Message-ID: <87ecbpm69b.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x334.google.com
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

Guangshuo Li <liguangshuo@mail.sdu.edu.cn> writes:

> In get_insn_record(), 'str_hash' is declared with g_autofree and passed
> directly as the key to g_hash_table_insert(match_insn_records, ...),
> where 'match_insn_records' stores the raw key pointer without copying
> it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
> a dangling key pointer in 'match_insn_records' for subsequent lookups.
>
> Steal 'str_hash' via g_steal_pointer() when inserting a new record, and
> initialize 'match_insn_records' with key and value destroy callbacks so
> both keys and Instruction records are freed on TB cache flush (via
> qemu_plugin_register_flush_cb()) and in plugin_exit().
>
> Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over =
translations")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Acked-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


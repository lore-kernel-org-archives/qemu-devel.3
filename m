Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A754606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YbmODUDD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQil-0001IX-AU; Tue, 15 Dec 2026 06:29:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdQij-0001Hk-JO
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:29:25 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdQii-0002kM-2v
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:29:25 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so350788f8f.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797334162; x=1797938962; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
 b=YbmODUDDlIRqGqnDNyCnXrvtwXtqd47KSDm24UKkoMn7d+hVM/WNC/5RSQQqvfnIEK
 UhbGCqd6sxQMgPHWoMPx3KEmUsJZV7xsd6OwyE76KXqeX39TheLB9BpnSLbA52uUCdyJ
 2/P5lTQP9+LosLbr4kIzBV9EIZwN82eX3sUgop4GxjNjM+xqzOfslzdxCjcl80oFRVIC
 G55ZQUi76eLkz42a0JJoZSguIEIYSZDkDSZ+GGBlJTnxF9Xo27DVqNxkeGE6uu2y++69
 dSNVO64ybSt6jNycvnGM4kb1YCvfY5hxhA05OKnrnrPdY0SP4qnjRQqM/UHpns/IhXpU
 sFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334162; x=1797938962;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
 b=ZtSgbwrZ8Hm5ST0AiDlfaG6QpbkOX51BW5SAuVAgMiEXvSOH1KzrPPrsZaVDEY5jVh
 4Ei2D8dUK/9z8AqaoRwDc4x/Or3F3esgTbP3THq1XwQZA1gpnGs+fuAfqtBMCsIuYJgo
 w0wLEkohezUOLUDTRe5beoftC8pXptdn+BjNMdhibx/BHEf8HoKe34HdI+ZOn3qZNCYT
 ANXdaTObAq8LJeATZZvro+kJmx7J7gBI7215i0RM+Cb1f7vLc/zbE9vbfJ4YmMbEHIpv
 hcB1PqqHwnVu6Rzmb21NoP9TWyoS3cAf3zFhibPHzU1qgywdkbUPsqj7mPALJa/mx+Vn
 yzDw==
X-Gm-Message-State: AB4q+uGXFDSCd+52dLlFypclngGkbc6Tk/LL0aAQukIlCoIb5bh/ra77
 hYzW53wxA1zughxMLqpoqy9/Qz4TIOJYUJS/RsL41eHw4ANMe/+A41ANoeReNUXwecY=
X-Gm-Gg: AZFdTZciFAgWBW9flJqXAJPr9HMaIpzul6jMJSgCOfoaq4lxtt38XDr9bngAMc7g1xZ
 /vqGxpMJan3kpcDgvUCF3koMgs6p46AemLOVNqHqj3NMvQq6Y/0gu2OIH4EVsPWyqZFtelZPYnC
 biTAB+2Iehki1OivS4ivggiw1xC86op3S1zX9t+JmPWsSiOvhB1Eib9RaqZQUwvj+QgmQ5x/vzY
 Ynpgr8Ihs636Fv/TN66dqTjR2IpfWon1y1tUpCgtTSwCIbaH73HYFI7pY5uInv+nWnjNtJGh5lX
 qqrCZ0E5Nxklk+lC1Z9UYIR8jwMMK1VdNCDl44bLPFqRyOqfZ0y675+ohNfrE7mDAyxyhUa7OBA
 lHUORsz1cpL+VOdRJwQK1BqsiJ0YXXvDgCs+mN8bhrCTpVkiJ2Q/p668GkxBe9AHGsnS+umFPwG
 Fh0flZ9+CEolOYnPEtvYQcnD31rPucyLyCLHS7c2w6R/GvoTFTsS4tsmMEl9KtKSn7N4rrR/cnL
 hAcYvTZqzSBHCyK4j7/aa67fPyEDv9aQuGFj+lpvv2o9Nb3jyRywtCNs9YY3eHYV3kGqgVhvlvE
 jfJH5IN/AhMHiU4hEnsZl6I/A7EBH/8aNE7PGx/p3RmPG0QttA==
X-Received: by 2002:a05:6000:481a:b0:48e:6f76:de9d with SMTP id
 ffacd0b85a97d-4e925402862mr3355708f8f.46.1797334162450; 
 Tue, 15 Dec 2026 03:29:22 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f29524asm3227577f8f.48.2026.12.15.03.29.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:29:21 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9D6FE5F819;
 Tue, 15 Dec 2026 11:29:20 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Bjoern Walk <bwalk@linux.ibm.com>
Cc: qemu-devel@nongnu.org,  Steffen Eiden <seiden@linux.ibm.com>,  Andreas
 Grapentin <gra@linux.ibm.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 David Hildenbrand <david@kernel.org>,  Igor Mammedov
 <imammedo@redhat.com>,  "Michael S. Tsirkin" <mst@redhat.com>,  Richard
 Henderson <richard.henderson@linaro.org>,  David Woodhouse
 <dwmw2@infradead.org>,  Paul Durrant <paul@xen.org>,  Song Gao
 <17746591750@163.com>,  Bibo Mao <maobibo@loongson.cn>,  Xianglai Li
 <lixianglai@loongson.cn>,  Jiaxun Yang <jiaxun.yang@flygoat.com>,  Matthew
 Rosato <mjrosato@linux.ibm.com>,  Farhan Ali <alifm@linux.ibm.com>,  Eric
 Farman <farman@linux.ibm.com>,  Cornelia Huck <cohuck@redhat.com>,  Halil
 Pasic <pasic@linux.ibm.com>,  Christian Borntraeger
 <borntraeger@linux.ibm.com>,  Ilya Leoshkevich <iii@linux.ibm.com>,  Alex
 Williamson <alex@shazbot.org>,  =?utf-8?Q?C=C3=A9dric?= Le Goater
 <clg@redhat.com>,  Peter
 Maydell <peter.maydell@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  Zhao Liu <zhao1.liu@intel.com>,  Nicholas Piggin
 <npiggin@gmail.com>,  Harsh Prateek Bora <harshpb@linux.ibm.com>,  Amit
 Machhiwal <amachhiw@linux.ibm.com>,  Chinmay Rath <rathc@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,  Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,  Weiwei Li
 <liwei1518@gmail.com>,  Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>,  Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Chao Liu <chao.liu@processmission.com>,
 Peter Xu <peterx@redhat.com>,  Fabiano Rosas <farosas@suse.de>,  Laurent
 Vivier <lvivier@redhat.com>,  kvm@vger.kernel.org (open list:Overall KVM
 CPUs),  qemu-s390x@nongnu.org (open list:S390 PCI),  qemu-arm@nongnu.org
 (open list:ARM TCG CPUs),  qemu-ppc@nongnu.org (open list:PowerPC TCG
 CPUs),  qemu-riscv@nongnu.org (open list:RISC-V TCG CPUs)
Subject: Re: [RFC Patch 3/8] kvm: Prefer including "system/kvm.h" over
 <linux/kvm.h>
In-Reply-To: <20261109171036.3806884-4-bwalk@linux.ibm.com> (Bjoern Walk's
 message of "Mon, 9 Nov 2026 18:10:29 +0100")
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-4-bwalk@linux.ibm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 11:29:20 +0000
Message-ID: <87ecbiixyn.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bjoern Walk <bwalk@linux.ibm.com> writes:

> "system/kvm.h" provides scaffolding around usage of KVM definitions from
> <linux/kvm.h> and can act as the central include for KVM-related definiti=
ons.
>
> Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
<snip>

> diff --git a/backends/hostmem-memfd.c b/backends/hostmem-memfd.c
> index 46489212..9341169e 100644
> --- a/backends/hostmem-memfd.c
> +++ b/backends/hostmem-memfd.c
> @@ -20,7 +20,6 @@
>  #include "qom/object.h"
>  #include "migration/cpr.h"
>  #include "system/kvm.h"
> -#include <linux/kvm.h>
>  #include "qapi/qapi-type-infos-common.h"

I guess this clashes with e66e5d5e3504 ("hostmem: allow building without
KVM support") which was merged a week later.

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


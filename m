Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54C9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YGUZGlVq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKGx-0007SJ-OC; Thu, 17 Dec 2026 17:48:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeIXh-0004qK-Gf
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:57:49 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeIXb-0005uK-Qb
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:57:35 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-680c21f000eso920642d50.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 12:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797541047; x=1798145847; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mrWNnGJndCZMsQ9W7j6HbpKOkU7IRth1grzsGsGyMIk=;
 b=YGUZGlVqKss/cfV0es/UF7wLcpI7N6hT03fCv7QkJe/ecvdlCPmIIh1P4px0hJr4Zm
 Vgz9bIZBOrK7vQu7tI9rLkFGwQF2GKbY1VjHu0cBt3lo3MRPnaUW8s/W6vX+kUJscP3d
 3Z1/k3BkiZr8kdTC6EjjAKExXWR8AhHezUC/GiyGs1oemvCemYShEPsbuwYkKsrEjxVc
 ner92fva8vCLJqpQRWxuqmAYfp/OMJ6XZTctCBqsiFGzwz8MLnE5dznaHb2UntIlet3s
 DmfJgpVOeoVvw7dNi+pPrHrmLGmtrPP33bvTu9v/vpt5xWaGSx7B7/bmtLNNixSdRWfQ
 w1+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797541047; x=1798145847;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mrWNnGJndCZMsQ9W7j6HbpKOkU7IRth1grzsGsGyMIk=;
 b=YPW07iaMW54jO4tjnIRxnnk1DYwlYn8Idg0kaQERnwRtvt6XPzSCrxiVvU8ORQKuTV
 jqqiOmSR3J7FSFKT2dKXtdSLB7P1GcUDnDz6r/3pvmfQ1A8c5OqQF7HWU9ucqhJsUosr
 qMJW5fchZlK41PX/4ydb0YZVkXxyuHI/f7WSPveDvnw1iBkpVcOp+LmeIHgqVmAo2+pt
 82W4QnD+vz9YZwVLshQ+u+S8OQ0/S26zg2/vk3/2KE5PdGqxOSjeqIiyiwMPtk9HFUm0
 jhl1fZ/56Z8Q2TOWr+8xGigxg908Eloed6kjmMSaCnV1nFxVEjDbWHcm2sLfFP1dYb6O
 yrrQ==
X-Gm-Message-State: AB4q+uHFVUrN6ogPHPzBgCLnM1E5/nopTtJB3E9ImFVXOsfCj0RpQ/ix
 cLG5Pf3fVb3ud9HPA4Bz8Y9IHSh8KjUL8l/WQsmlnsZBptOA90+hYJL8xJc+lym2PbU=
X-Gm-Gg: AZFdTZcKmj2UXHhEIg8tQuHMWFwnmLx5iCLYzp+8EfuQsPSVDAGDVyDwnMMfoQ2csxi
 5zm+2qmUNR6NnXoS9oGIk35qqC894JIql7JQQVXPx1IkSh9ZvTekL0z90HeB240CpGXnRtweAHj
 oqpfkNILAD+op27VxFapv+7i1UpZk7L79MdztRUGQlPVn9mlm74IR7YuzLCN59261r58LX5ecQB
 ugdtX1OSiOb99TNdgId+GRAv7ck0Jp0XfMy90h/OLzX/8L4uqHxULspP03gb0B5lXFEd537BW/+
 QWn+Llwv3dwKADhf0qFJr+KU8Dn/atyb9woB7bwhIR8V1s1FL4zdZCpREKksVJGDEkAzSlJkGPY
 45omYcDK3uaF3F/MorpZuHA6ajtXQr+FPJ0+LaDf8oIHMeADFyL/XxafTd1zKHLGsF9K4BQuwI9
 /PoBZj1oLwMbDbBizQhE4oY7k8BwYObGqxh+Sq8fkP3xtgS2LCJ1vQFcTTd2Djay9S5AikZUBKZ
 v1QDqa5hb1Zy+rJGyqGUwxMRewMEb7LUDOiG4ds/m9bN/zvYkBQw1oXVTtnxF5W4jZZVi4SVrcT
 aE9qxrqKrH62kB/nKGZhjMmkOs5XlgDWZPTVp3C96as5bE9i2uWiHJtW1Z+GbZH9b8Qwd6dM9KK
 g/JheMmLmpNw6eKs=
X-Received: by 2002:a05:690e:118e:b0:67c:27cb:b3e6 with SMTP id
 956f58d0204a3-680bd5fc2a4mr1486823d50.84.1797541047163; 
 Thu, 17 Dec 2026 12:57:27 -0800 (PST)
Received: from toolbox ([12.55.13.134]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68095382a78sm3513536d50.11.2026.12.17.12.57.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:57:26 -0800 (PST)
Date: Thu, 17 Dec 2026 14:57:18 -0600
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 0/7] Add i.MX95 machine and EVK
Message-ID: <netklzcgngffjfgcq5m2z6fwwj66zy7h2xl55ucw53pomgrgvb@bsljtwcxgq6n>
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217100117.2401617-1-radu.pascale@nxp.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Radu,

On Thu, Dec 17, 2026 at 12:01:08PM +0200, Radu Pascale wrote:
> This series adds minimal support for an i.MX95 SoC. `imx95-evk.rst`
> contains information related to building the images and running
> the machine. Note that the Buildroot configuration mentioned is
> not yet merged in upstream.
> (https://lists.buildroot.org/pipermail/buildroot/2026-December/818265.html).
> 
> I plan to also provide a functional test once I identify where to
> host the images.

I am in the process of adding a RISC-V machine [1]. I created a github
repo that pins each of the fw dependencies as submoudles, builds fw
images in CI and publishes them as tagged releases on github [2].

Maybe you could do something like this.

[1] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-9-462c078463e9@oss.tenstorrent.com/
[2] https://github.com/asrinivasanTT/k3-firmware-images/releases/tag/v0.0.1

Regards
Anirudh Srinivasan


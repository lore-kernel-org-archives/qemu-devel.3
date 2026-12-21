Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C41606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zGk6r4ur
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeCM-00079p-Aq; Mon, 21 Dec 2026 09:17:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfeBt-0006rF-SE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:16:50 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfeBm-0007rU-Js
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:16:40 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b5c0d8a835so38684607b3.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:16:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797862592; cv=none;
 d=google.com; s=arc-20260327;
 b=MUijgb+pzR6QiL9Pi05yjm6N3lksF1ohrcUmoLgwaCsWcPsojD8D0bXGfNRGrzfWMh
 bUnhIvX/UAGrJW26ZRfdqZAsrYH5Z2SZrAWovsAzaG2+vTKPhnsmDCHmONC50fv80j54
 e/MuJUXBoGEq0TIVKUbGEIFaau1Ib7ycRz1I6Fu67j+lzPNrZKEdkbO7zxnreEEl90DO
 h1t+hNCrzQpbOAzSYxr+4aJ7w0rD3ouMBL2eyhkQII1IdIp/qSTBppYnscgMM5Ir0T9c
 NUNTkpzVnu/gZs0orrTE6Rl5XfTKL6T9jCAc3YT6jlGyAnbOOUVKLJ8A0oErw0I+VUs+
 O8bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=vcNSvelzcvO0rfHhXtIG/GY6DvQhxETmdxVPbPAYDJ4=;
 fh=WcCd8u1pBzuk/XGRfZLCeKWKUssea996Vc3dAUNbGF4=;
 b=bhnwAMpBJOc/q7wJf94Ej60o9TeII5ITaL8uY0DtZL+8PSfj4gqpdHwCYlTLqi4yUs
 JXiFahJuSzdZ9kuoxnuRKBanPNZSMjgO/F6cTTq6+ern7SAI3ha5CevJnCIZ5G4q6AzK
 RZ1PEc/7csRIAkWcEsJTlEc1yhaKOxUdR2uHxoLqjiZhqDS66yX6upKs1Zruk2O4KekV
 e+/F4AI+UC0FLYs/IWEjJZz+HfNFogbDt8MsmVGseUn2vhE5IQonJwZWMjWLzh7ZC1uk
 ziiG9XEsrjS6K586kaULUiTAo+xV+fwrE1ZbgEYB/euFEm3yIE+GgQZ+4K6xwtvu17qI
 /e5g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797862592; x=1798467392; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vcNSvelzcvO0rfHhXtIG/GY6DvQhxETmdxVPbPAYDJ4=;
 b=zGk6r4urSPYEQIj17i7W/2blz5IMrnl5NZURvde2vhaA9pxx8u5/gvnznOVHizfpLo
 qaPItAOZE8gvVwDxcPGDve9YKI9FnKpUkl45GsW1tnVlK6C8lrY+eYDFjLd4wlalAy6S
 IN57kA4DtUm8CzO2dtJWE1Evg7Jm7Kpc6gEFgK2wDZvBc+neqUlfs97FvMRtcb/gdtKQ
 atEI7wtgsbigbWanjW6MZHiufWKwwekOE7iZYrtukYFTxs/iNbdaLD2lc46hoS1p4SKf
 9bule8WUhV2wr+sMBiqSUW7uiSHOPfnkASnyrcnqsgoHUVtmx3sB+8ZZuJKUnWS0mf2D
 hFmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797862592; x=1798467392;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vcNSvelzcvO0rfHhXtIG/GY6DvQhxETmdxVPbPAYDJ4=;
 b=GG8p5Wavanuq7wq3d5dbpDjeBuK1Pak5JZXfumSDxpHNKTSOz2LSsgnmM26PYs1B5k
 kHD/SaqsmE3zv4USaCD70TR13OJV9v9adNSExIa2hxWsR6dOA+HdD3TTUx6LMZ8nd1Z7
 /+HqMJv31OsNQq3Wv8+nLr7jZzrZwxTKYF35HKF537WaiBMkzdTZd1qe+D8FhUjheMCK
 lb+RIcbmEsRYvD5Cht33B8cZaZdj4kgRfeyHQwFf2ti8FEEBjdeaEugV5B4QjT9TZDQS
 5WSBOM6Kqk2fc9ay6ugO0YgtL1o5cnYiPORG8VdMW6k2OstzbkBLL2WssiLNt8Ic4lEi
 899A==
X-Forwarded-Encrypted: i=1;
 AL+hErEWWSsIgxws+fR0HA9Quv5XJ2eM/0Pl8AIKkO/OeqZfhqYqIsAGvRa7Plxd72LSMpMaNX805fEy5j3W@nongnu.org
X-Gm-Message-State: AB4q+uHcSIsr6zovEe2zMzV+DdkQ85d8Ymn5R9nfHeH/ZdXxMD+0nPrT
 svqg1IMKpuUQAxJ3wqaZZPsV0yR8Rd5NpUgO5YQBXnX+1rhK0HKmUCrid4CgwWRWd8Jr+scGRdb
 N7/ikZD/3c4XyQvjxmZYh9IaZZy/nvuTVUlilZDo8Jw==
X-Gm-Gg: AZFdTZcz8LZXd4DQN0/68aMjjh7s/4W1Tj0wJ9VbMnZh2004OgCBagRJYfnQNmNAEgs
 wT+taEE0/kzs7L+k4qDALwOlEtGXuecySA55S6vEY8awff0OOkd9nV9SsHKpVqckdroJTfq6l/d
 R9OiSk6KE8wbBr3ELanOuk0Flmf2aik/8h9QbKhPaidnb5qtRWGEy9zwKw0KLWx/RKSK2LS8JqJ
 rq3vg4o27mugroRYjGePDz5TrYezUl6n1CLTnquzzmsdL2mvYmzGPUXS6x26VE4QxyeEy+NAj62
 HZdQXs+Wpmc3a01Hvn4q/0BGqPhF4wQI9Pl6n2HrqpBSyu8NfiN2LMWv59RFLxMBg/nxwke2xc6
 H//bkZBSPc1brbT3HsIVI/p70XGtdQ7ZBTdEkUTW3+Djy7uDxOamPT48FuWNK8wGBpXavC52hMn
 IyIctTcb1iA3NcCte506QHJwpscQxtI+icQsjVvkr6aw==
X-Received: by 2002:a05:690e:478f:10b0:67d:b023:9643 with SMTP id
 956f58d0204a3-681d9ed037fmr1575496d50.42.1797862591768; Mon, 21 Dec 2026
 06:16:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119071355.3520249-1-kchiu@axiado.com>
 <SJ0PR18MB44792CDFD84B514D8D636DB8D3592@SJ0PR18MB4479.namprd18.prod.outlook.com>
In-Reply-To: <SJ0PR18MB44792CDFD84B514D8D636DB8D3592@SJ0PR18MB4479.namprd18.prod.outlook.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 21 Dec 2026 14:16:18 +0000
X-Gm-Features: Aa3M54oq-N8aGMp0dxnyPk1r24P_WjnvDNfFspt3K00AE5F5zaMsSYyxxeowED0
Message-ID: <CAFEAcA_3W7mowyzgCvp7tF4MXszPey_AJFXq2QmyTvphtHJjMw@mail.gmail.com>
Subject: Re: [PATCH v8 00/13] Add Axiado SoC AX3005 and EVB
To: Kuan-Jui Chiu <kchiu@axiado.com>
Cc: "mark.caveayland@nutanix.com" <mark.caveayland@nutanix.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "163wangjack@gmail.com" <163wangjack@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, 
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Prasad Bolisetty <pbolisetty@axiado.com>, Ritzen Yang <ryang@axiado.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 at 07:39, Kuan-Jui Chiu <kchiu@axiado.com> wrote:
>
> Hi Reviewers
>
> You probably are too busy to review this patch set
>
> Since this patch set is too large compared to the v1 patch set
> I would like to split this patch set into individual patch set to easy the review process which would be
>
> Cadence UART fix for MMIO and BXRS register support
> Ax3000 SoC fix
> Add Ax3005 SoC/EVB, document and functional test for Axiado SoC/EVB

Yes, that sounds like a good idea.

-- PMM


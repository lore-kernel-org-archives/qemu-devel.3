Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E292606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=FIq605v3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQ32-0004Rd-2y; Tue, 15 Dec 2026 05:46:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xdQ2w-0004Qj-Oh
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:46:16 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xdQ2v-0001rR-3Q
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:46:14 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b5912156e9so117044a91.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 02:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797331571; x=1797936371; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oWzKba6Ce1NHDZuH+l16BMH0Qh6SelKgQ/55NOGoDdI=;
 b=FIq605v33Ondftik2uqkxy/hnCjGwcRM5Othy2fVaC8uPrvTDlQZT7EqsK1YcLcYoO
 i9gWSv/e/K9LXQS3hw3jF/+fgmVeho63uvpKLN0Ehq2qCKoUQt5gwlqar/aGxGZE5Lat
 xJbXUB/vtgBpTrRh3bXsJU5zhTVpb1YGHpTnQ6Im9HwOmZ+a+BuyGqS++sSRRoeaAYN3
 S+MukZrZ9f1znxDNOajCQ/pm+qlSRkDg8upbJCoLonN3Vijr/0qwVusWbS4sronkkNbi
 l0wtqGSeN/7jvBfYYgXmTotG825cpG3AOBFBiVbAg6OOgfsf05EA68YqcX47ZPlPxfdj
 KRfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331571; x=1797936371;
 h=content-transfer-encoding:content-type:in-reply-to:reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oWzKba6Ce1NHDZuH+l16BMH0Qh6SelKgQ/55NOGoDdI=;
 b=OES2dJqI1beWamqEB1mLitmEI29uJ5KNAS/9muxXznHXxGYXwaCF69rT92XrKe9rYS
 4ajwo/R38BiprAt18Nx9AZqA/wuP6rJZU3TzbRkDo3KwneE5hIsrIOHq1pk2UH/oh8pT
 BL4CV6XpIDG+zxdl2xTJv9zghDv7t0HX97Z+7tcB6MpaM1X+GPVV0g82nrOmUQidL5Uo
 Nl++E4sFQ5QmPPIh/pkerv7HXaJjhbIUK2YHpcyxAzSCwhIZ1VlR+8v19+BtVTmnYmb2
 u35r/bFeNrEHT9Up3CujW/HNGgY1Xt6TZ2SMB8wFk4kHx2G8goQuH6SsfYJHsbf/QvV1
 HWLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFnkJJRGzukEncsSvXeUVMLOExwBSJVBlMGAQReErYVwwk0j341nnoYFMGP216l9s2Q7FBtmrTDjAet@nongnu.org
X-Gm-Message-State: AB4q+uF2bq+7/c/jPAjhrXSPq0lfLJkeXs2HabOKKLzhoUyBYWY/fRQS
 3bWe9xYiFCZd2If4YYc6xvPLnWVIbW4WbGFW+9BbcGTzkAe3h5wi6Ys3uovv1uI+OAo=
X-Gm-Gg: AZFdTZciqzBF943esnGCArHiO1XXVr9sLrFHK7sMDCi44sXDjo/h8cRV/VJTvgBKQ5j
 x93hzgEVMiui47XoWOyjd4pKlAOF4Urr/+aPGRZCqHlGyiq5w0iHMuOdTeNXIS7fCgnuxEovY8K
 yxfEIs88Fs2YEHeq/a4DMkzRZag3BzmeHep4he4vGoAClihJm/oW79uyA+PTCpmd3XRLfbZTGv6
 RbTxVwG7q3/r74lS7vyBPo/SNRC/wfxkAXiUxnMaTFL9ds6btJ/+mWD7RzIAi0pp0TDHfXmNGCY
 43q3d49uogE6EKT9YZSqVrwTiWIovtOP4SPSBinRVuRFaILzclscPenVWkDDYLOHGySpZhbSEUb
 0ZfH0tDPhrmebUXoWyKiKfurpS9Q12o2WGpFQXopzzCX7bEaN86EC6vgtkDC4IuEMwsphzPvHkz
 HY0DkWr3o/hWkc/KGb+hlWQgz6yHYQkK0fD9wMxqD5vpVOYW2FltB7mwLaxVVkpENFJmWlL1vrU
 4Q82Wod6T8t5+BtloTsFgd9qU75/ZRRpWYOvL6k2/cHoVm7vmQAV0H6pt3rQ5CFgJaQWzsMuAk5
 A/fUb9QOjyCYE4GE+yyhaFhL6F8SGrZh6slyFU3nCZAaKdheESXfkSLO4blnR2IV
X-Received: by 2002:a17:90b:4c4d:b0:3b3:cb03:8740 with SMTP id
 98e67ed59e1d1-3b931456d16mr2743763a91.5.1797331571064; 
 Tue, 15 Dec 2026 02:46:11 -0800 (PST)
Received: from [172.16.1.178] ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352ef9b5sm3342213a91.11.2026.12.15.02.46.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 02:46:10 -0800 (PST)
Message-ID: <dd0f6389-b4f1-454f-a722-ed473f11bc37@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 20:45:35 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/i2c/designware: Let qbus name i2c buses
To: Joel Stanley <joel@jms.id.au>, Chris Rauer <crauer@google.com>,
 Alano Song <alanosong@163.com>
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-devel@nongnu.org,
 Corey Minyard <cminyard@mvista.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
References: <20261209021026.11731-1-joel@jms.id.au>
 <20261209021026.11731-2-joel@jms.id.au>
Content-Language: en-US
From: Portia Stephens <portias@oss.tenstorrent.com>
In-Reply-To: <20261209021026.11731-2-joel@jms.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=portias@tenstorrent.com; helo=mail-pj1-x102f.google.com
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
Reply-To: Joel Stanley <joel@jms.id.au>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:10 PM, Joel Stanley wrote:
> Currently all buses are given the name "i2c-bus". On the command line
> the last bus added wins, making it impossible to refer to other buses.
> 
> Instead pass NULL and qbus will give them a unique name, numbered in the
> order they are registered.
> 
> Fixes: 8dd2e138bec7 ("hw/i2c: Add DesignWare I2C Controller")
> Signed-off-by: Joel Stanley <joel@jms.id.au>
> ---
>   hw/i2c/designware_i2c.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Portia Stephens <portias@oss.tenstorrent.com>

> 
> diff --git a/hw/i2c/designware_i2c.c b/hw/i2c/designware_i2c.c
> index daa9714cb7..4aa4e01d32 100644
> --- a/hw/i2c/designware_i2c.c
> +++ b/hw/i2c/designware_i2c.c
> @@ -697,7 +697,7 @@ static void designware_i2c_instance_init(Object *obj)
>   
>       fifo8_create(&s->rx_fifo, DESIGNWARE_I2C_RX_FIFO_SIZE);
>   
> -    s->bus = i2c_init_bus(DEVICE(s), "i2c-bus");
> +    s->bus = i2c_init_bus(DEVICE(s), NULL);
>   
>       memory_region_init(&s->iomem, obj, TYPE_DESIGNWARE_I2C, 4 * KiB);
>       reg_array = register_init_block32(DEVICE(obj), designware_i2c_regs_info,



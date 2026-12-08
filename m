Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043C3606A685
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XuhqNPVI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hOA08vtP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazGn-0003CM-I5; Tue, 08 Dec 2026 12:46:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xazGh-0003Bb-SW
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:46:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xazGd-0005ki-Iw
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:46:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796751978;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=osSwHIDII1mJBbr9OhB8762AZOpjqBK8yWoqLbcdCZo=;
 b=XuhqNPVIyxZXJxMmhv6nEpKyrB20+p3mJlPbYY/Sy5k/oOqpLm1sC/DJiB+KhOKESS/3Gh
 QkRFiBKDPKv7kcGg2y7f7HRe4RTfcTAawdOjlmv0IA6gASqq0JC8X3az3PcibYbEDoM7We
 nOPoBNYzPqLfa3k5J4xA496y5SgEp7c=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-45-uELLFxJeMH6jxN0ylLXHoA-1; Tue, 8 Dec 2026 17:46:16 +0000
X-MC-Unique: uELLFxJeMH6jxN0ylLXHoA-1
X-Mimecast-MFC-AGG-ID: uELLFxJeMH6jxN0ylLXHoA_1796751975
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4bcda4c853aso99231f8f.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796751975; x=1797356775; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=osSwHIDII1mJBbr9OhB8762AZOpjqBK8yWoqLbcdCZo=;
 b=hOA08vtPDwAD6LOdJ78yU2wdKTRNcYP8iQi1T+U0ND2sEj6TWs2M1FNmB7s+YoRvrJ
 ncOvQ/SoExZ+qBIB1eERL4u5TtufRppVF1Zb5kf15/Bffi0qJ446o1ne4I+HSoIAmzQl
 UcJ75lKo1F2BkBLnefPZPImkBJBq03u/p/pww6V+PrAIO1LZ0XWQVe3gmauQZaorGtup
 NbJJpBGlSejo3AOK++3/99p29gGnw8gIHXNsG5BdyesHlIbBynRL5y7YYLJkrONyHw+Z
 NRD/+pqwF43kSL101Av/ZAR9he3G7YNRIpRc1O67+xH7yZVr+mXtBpvLMPDrlLEWI56w
 CJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751975; x=1797356775;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=osSwHIDII1mJBbr9OhB8762AZOpjqBK8yWoqLbcdCZo=;
 b=tof0dxOL2w7NSc+EY6D2ebG/psrF19PggjsgS7wsV1zjNwuHbC/gkNB8GUrdJkjRrP
 doAKhcu7TVhd0p0+PmM22bmRTNL015FqR6fwAw4QqzRoSThVa0/pcaCkA/SSL9PgEsle
 PPvPMmw+rmIRt7ID5lI90McTXySZH8or9TCf8K5CcJxw1JA+sDYp7VptjSB34a2tkaCF
 xA+TQoC46FO3V6HJDV6BgYgGbv/GTaX1DwqHHjYgEXgnpUcXXpugQfL6XBZCBBnDzWDk
 nVjJoNusf1GClAmHVNXly7qTY8K378kXZhQPpCLFz/BD4h7GwjWRHt+xnFqWvwLr4zqG
 nRgA==
X-Gm-Message-State: AB4q+uGoNrRX3gNA2SLnP9cjrRSmjXKDrgrlPSHRXtHlSVQSUCEJ8ESf
 PayOr+rD56KFrqEJAjWyBexm0aXOIvYpgxsANHSkrZPXk0Vb1rijsDEHmFNVhyrARBPAwWzDKYC
 yA5p5vtZElGMvbxW6h9ewBH9C1DjFJazMD/IgZJ5lkxrvsc1dOtZmw4kU
X-Gm-Gg: AZFdTZdD8K/e5xHegQ2h0lML3ODkE1jTGRyR9kflZMRueAFsfHALYUyo6WFgSGqYqFx
 9mpK2J3siczzHrPpwYIk1tO5ppiSTr41i+KPpYnhE0hvqzt1Clo6do+ZTf3yOuIee7C1SryYvsc
 EDJCiHHLCYeRQR0S5xNA150vNrme/+LH6o1bLIrX0eUTKmPOBtQSaQj1bb9hCUCc9q21vUktPQJ
 9EBORtx2XIZKZgetMitr9ak5r7fyxWqbJzFCeBZvLd880RG8JZx8FEj4S5aOsm94d+VzIO44kqt
 x21Vcck0gNQsZcq83mdR9EZAlArJexTJuAdYHvNl8df7ajgppZ9xhQj5iypAz8BF0+SMx7xfPK/
 Sp/CM690QkjGq1dlyefBUjHuDsS0kH+BTOK5ic76OAmCccNpNdz+xD6IbshE+Kk57hCB5PXeG2J
 DzhPuPme+6Zc/ybEc=
X-Received: by 2002:adf:f9c6:0:b0:4dd:46df:f17d with SMTP id
 ffacd0b85a97d-4e049f8a500mr111644f8f.40.1796751975024; 
 Tue, 08 Dec 2026 09:46:15 -0800 (PST)
X-Received: by 2002:adf:f9c6:0:b0:4dd:46df:f17d with SMTP id
 ffacd0b85a97d-4e049f8a500mr111609f8f.40.1796751974629; 
 Tue, 08 Dec 2026 09:46:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a521b70sm442373f8f.58.2026.12.08.09.46.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:46:14 -0800 (PST)
Message-ID: <d69cb3c5-3dc5-4c04-b36c-209e3e24732b@redhat.com>
Date: Tue, 8 Dec 2026 18:46:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 24/35] hw/arm/smmuv3: Guard command queue register
 writes
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161934.3648016-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161934.3648016-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 11/14/26 5:19 PM, Tao Tang wrote:
> CMDQ_BASE and CMDQ_CONS can currently be modified while the command
> queue is enabled. Ignore these writes while CMDQEN is set, using the
> model's synchronous enable and acknowledgement state.

Mostafa's comment on previous patch also applied here.
In SMMUv3.1 and earlier, this is CONSTRAINED_UNPREDICTABLE. So explicitly say that you implement the behavior mandated in 3.2 and later, write is ignored.
> 
> Mask reserved CMDQ_BASE bits and update the queue size when writing its
what do you mean by "update the queue size when writing itswhat do you mean by its low half"> low half. Use the high-half mask for writes to CMDQ_BASE + 4.
I would suggest
"also sanitize written data according to RES0 bits"> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> ---
>  hw/arm/smmuv3.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 127be4ac8e9..e5f057113e1 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1762,7 +1762,13 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>          bank->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
>          return MEMTX_OK;
>      case A_CMDQ_BASE:
> -        bank->cmdq.base = data;
> +        if (smmuv3_cmdq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        bank->cmdq.base = data & SMMU_QUEUE_BASE_RESERVED;
>          bank->cmdq.log2size = extract64(bank->cmdq.base, 0, 5);
>          if (bank->cmdq.log2size > SMMU_CMDQS) {
>              bank->cmdq.log2size = SMMU_CMDQS;
> @@ -1884,6 +1890,13 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          }
>          break;
>      case A_CMDQ_BASE: /* 64b */
> +        if (smmuv3_cmdq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED;
>          bank->cmdq.base = deposit64(bank->cmdq.base, 0, 32, data);
>          bank->cmdq.log2size = extract64(bank->cmdq.base, 0, 5);
>          if (bank->cmdq.log2size > SMMU_CMDQS) {
> @@ -1891,6 +1904,13 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          }
>          break;
>      case A_CMDQ_BASE + 4: /* 64b */
please remove this /* 64b */ which was there before and is meaningless?> +        if (smmuv3_cmdq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_BASE + 4 write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED >> 32;
>          bank->cmdq.base = deposit64(bank->cmdq.base, 32, 32, data);
>          break;
>      case A_CMDQ_PROD:
> @@ -1898,6 +1918,12 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          break;
>      case A_CMDQ_CONS:
> +        if (smmuv3_cmdq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_CONS write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
>          bank->cmdq.cons = data;
>          break;
>      case A_EVENTQ_BASE: /* 64b */
Thanks

Eric


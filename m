Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49811606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=G2FkorYI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xacjZ-0005jx-Qb; Mon, 07 Dec 2026 12:42:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xacjT-0005hZ-I9
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:42:36 -0500
Received: from smtpout8.mo536.mail-out.ovh.net ([51.210.91.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xacjR-0002BM-Ib
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:42:35 -0500
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net [79.137.60.37])
 by mo536.mail-out.ovh.net (Postfix) with ESMTPS id 4jjqDl2Hyqz88C2;
 Mon,  7 Dec 2026 17:42:31 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net. [127.0.0.1])
 by director4.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <alistair@alistair23.me>; Mon,  7 Dec 2026 17:42:31 +0000 (UTC)
Received: from mta6.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.96.26])
 by director4.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jjqDl1GPQz1xtd;
 Mon,  7 Dec 2026 17:42:31 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.4])
 (Authenticated sender: clg@kaod.org)
 by mta6.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 457FA1B4440C;
 Mon,  7 Dec 2026 17:42:30 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-97G00261e9a605-8a5b-4ae8-90b5-30af86404a8b,
 1A752642DE65443E0F43A06E821E1853070CCC1D) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <25122148-a604-4601-a3b2-d021a136e667@kaod.org>
Date: Mon, 7 Dec 2026 18:42:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/10] tests/qtest: Cover SST AAI word programming
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Fabiano Rosas
 <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, qemu-arm@nongnu.org
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <20261205163305.1623319-7-bin.meng@processmission.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261205163305.1623319-7-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 17295792898144316461
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFWSjq+lw48aIGVOW2EixLMjb1yfcVsMSusqmCNUVWp1Yp/ZuKdhbJiG65MWas/sKr1eIermFvJQNGT8xDhgSXCK4dHT0wrzETz+TVRwzWvxPX+Jx1AswB2q2KFazZZN3Do+ZHnMzYJ7aT+SqdYS3yzuMPbbzUQOeo6fVupJaCBrDTN2d/MgaX1HjuGigpz6PBepgOq8S4TipbH880dA6wT7kCASc+DoA2FEun50EMNak8miJCyDvmXXod5FAjQ+eTUAdiwDa8SF1oMFUaOQmPEsBNlqoEEpZd6aV0vIXja1MNc3smIg5MULZcEkxcGmIJSBBgLVwwFQ4dlr1/wVF0cf0EHxt7hPqqBId3+Q5yxx8gY1M+yK+ndWJyYWBFiOdUrWtwt4MwupssTsd5MW4w7dsJIeeCsAYCQrqRzqbcZ1rIg/CDgbNcgBL0K7ltB+Fa3FaaqPrHVdcyFC0yYBitikPTfJHRKWBpSn7GIln8dbSRzyNC5Q/g7tgmMBPM+oLXRC2nws7qyWKZLVuO+S4OVe/VBQYuKYTOV5jDAj426Ohl7aKzgNQ9kcAApmZtHeCYjHVpQXmWpEFeRTlg3ze7zSWoXDgpCxaGfy30kaJBgFdKiCQ2HYGrWjJm2CoJBC8gPOzbWNL4nwl7i5Wjfx6nYTtBP7h+XxVLs2p8ednwO0A
DKIM-Signature: a=rsa-sha256; bh=OGv8UyWtsk1DkaVJJ1eXPIYbKoSGW3oOj1i1Oa5eVQc=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796665351; v=1;
 b=G2FkorYINjzUDZK4Z5kxwz+BI5pQzxwvXNeYr0uLT9JxA05Xl6/Ry4agVVd/baCep9LFoHG2
 NWcplo/3pfwKEy5Pu6HzqrqTjt8oX3lsbSxz3VedNsKFgUnJU+YukvjnL9ToXtKCoawgP/yDSfD
 FyV4telSM1ETUhAahnYqhuvW0X9bMZL9sZj7VnGZEooTI5yDH3dHukkHpABVTIWrAMM4C7dL59I
 M1oVlcayKkxjFrg2/MPXad7y3g9SHOXNZ+DaN+lAXZN8LJFolsIbQQ5a3iXLpGE8xBjR1m7qIik
 Tf2cG42QGAXJREiW1/qTXTMx0XVlTv+n7egyJHkS24nig==
Received-SPF: pass client-ip=51.210.91.17; envelope-from=clg@kaod.org;
 helo=smtpout8.mo536.mail-out.ovh.net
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 17:32, Bin Meng wrote:
> AAI programs a word at a time and retains the next address between
> transactions. Changes to ordinary page or byte programming must not
> alter this sequential behaviour.
> 
> Add a standalone case for sst25vf040b. Program two consecutive words
> across a 256-byte boundary, exit AAI mode, and verify the data and
> adjacent bytes.
> 
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> ---
> 
>   tests/qtest/aspeed-smc-utils.h |  2 ++
>   tests/qtest/aspeed-smc-utils.c | 35 ++++++++++++++++++++++++++++++++++
>   tests/qtest/aspeed_smc-test.c  | 10 ++++++++++
>   3 files changed, 47 insertions(+)
> 
> diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
> index b61cf8ec56e..4897aa0aa39 100644
> --- a/tests/qtest/aspeed-smc-utils.h
> +++ b/tests/qtest/aspeed-smc-utils.h
> @@ -49,6 +49,7 @@ enum {
>       DOR = 0x3b,
>       QOR = 0x6b,
>       PP = 0x02,
> +    AAI_WP = 0xad,
>       WRSR = 0x1,
>       WREN = 0x6,
>       SRWD = 0x80,
> @@ -78,6 +79,7 @@ void aspeed_smc_test_erase_all(const void *data);
>   void aspeed_smc_test_write_page(const void *data);
>   void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
>                                    uint32_t page_size, unsigned int addr_len);
> +void aspeed_smc_test_aai_program(const AspeedSMCTestData *data);
>   void aspeed_smc_test_read_page_mem(const void *data);
>   void aspeed_smc_test_write_page_mem(const void *data);
>   void aspeed_smc_test_read_status_reg(const void *data);
> diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
> index b71b1843f92..a8600884a48 100644
> --- a/tests/qtest/aspeed-smc-utils.c
> +++ b/tests/qtest/aspeed-smc-utils.c
> @@ -467,6 +467,41 @@ void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
>       }
>   }
>   
> +void aspeed_smc_test_aai_program(const AspeedSMCTestData *data)
> +{
> +    const uint8_t expected[] = { 0xff, 0x12, 0x34, 0x56, 0x78, 0xff };
> +    uint32_t addr = data->page_addr + 0xfe;
> +
> +    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
> +
> +    spi_ctrl_start_user(data);
> +    flash_writeb(data, 0, WREN);
> +    spi_ctrl_stop_user(data);
> +
> +    for (int word = 0; word < 2; word++) {
> +        spi_ctrl_start_user(data);
> +        flash_writeb(data, 0, AAI_WP);
> +        if (word == 0) {
> +            flash_write_addr(data, addr, 3);
> +        }
> +        flash_writeb(data, 0, expected[1 + word * 2]);
> +        flash_writeb(data, 0, expected[2 + word * 2]);
> +        spi_ctrl_stop_user(data);
> +    }
> +
> +    spi_ctrl_start_user(data);
> +    flash_writeb(data, 0, WRDI);
> +    spi_ctrl_stop_user(data);
> +
> +    spi_ctrl_start_user(data);
> +    flash_writeb(data, 0, READ);
> +    flash_write_addr(data, addr - 1, 3);
> +    for (int i = 0; i < ARRAY_SIZE(expected); i++) {
> +        g_assert_cmphex(flash_readb(data, 0), ==, expected[i]);
> +    }
> +    spi_ctrl_stop_user(data);
> +}
> +
>   static void test_read_page_mem(const AspeedSMCTestData *test_data,
>                                  read_page_mem_fn reader)
>   {
> diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
> index b5ba981440a..22ae7128b28 100644
> --- a/tests/qtest/aspeed_smc-test.c
> +++ b/tests/qtest/aspeed_smc-test.c
> @@ -308,6 +308,15 @@ static void init_flash(AspeedSMCTestData *data, const char *model,
>                            options ?: "");
>   }
>   
> +static void test_flash_aai(void)
> +{
> +    AspeedSMCTestData data;
> +
> +    init_flash(&data, "sst25vf040b", 0x1000, NULL);
> +    aspeed_smc_test_aai_program(&data);
> +    qtest_quit(data.s);
> +}
> +
>   typedef struct FlashPageTestData {
>       const char *model;
>       uint32_t page_size;
> @@ -354,6 +363,7 @@ int main(int argc, char **argv)
>       test_ast1030_evb(&ast1030_evb_data);
>       test_ast1040_evb(&ast1040_evb_data);
>   
> +    qtest_add_func("/m25p80/sst25vf040b/aai", test_flash_aai);
>       for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
>           const FlashPageTestData *test = &page_program_models[i];
>           g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.



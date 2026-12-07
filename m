Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908C4606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=sEpT8mwa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xacjz-0005pW-Hf; Mon, 07 Dec 2026 12:43:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>)
 id 1xacjT-0005hE-1o; Mon, 07 Dec 2026 12:42:36 -0500
Received: from smtpout1.mo2.mail-out.ovh.net ([79.137.123.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>)
 id 1xacjP-0002Ak-1W; Mon, 07 Dec 2026 12:42:34 -0500
Received: from director2.derp.mail-out.ovh.net
 (director2.derp.mail-out.ovh.net [79.137.60.36])
 by mo2.mail-out.ovh.net (Postfix) with ESMTPS id 4jjqDb2jfrz420P;
 Mon,  7 Dec 2026 17:42:23 +0000 (UTC)
Received: from director2.derp.mail-out.ovh.net
 (director2.derp.mail-out.ovh.net. [127.0.0.1])
 by director2.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <alistair@alistair23.me>; Mon,  7 Dec 2026 17:42:23 +0000 (UTC)
Received: from mta11.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.54.105])
 by director2.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jjqDb1gKwz1xpZ; Mon,  7 Dec 2026 17:42:23 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.2])
 (Authenticated sender: clg@kaod.org)
 by mta11.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id
 3952F240440B; Mon,  7 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-113S007668d1b92-be60-4c97-830b-d14abdd7ca69,
 1A752642DE65443E0F43A06E821E1853070CCC1D) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <a6c66e97-a52e-4e13-8ba0-f8d55b9ec7b8@kaod.org>
Date: Mon, 7 Dec 2026 18:42:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/10] tests/qtest: Cover m25p80 programming geometries
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Fabiano Rosas
 <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, qemu-arm@nongnu.org
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <20261205163305.1623319-6-bin.meng@processmission.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261205163305.1623319-6-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 17293541094858271789
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTERBDUhbFLsEMLzM1O964aDnzViaDNmDD3hGr1Vv3uVNfZ+66DytlLUoNMUhdYbpoKfPhjOUo7zDNzvpfnP+bp6yg82/9QJAAzK0VD3io1nm+hVi2Oen8HBduakWq0mQ4b1Aalhb1xEq8MjmFaCD8vDnRrlCEB+kbIHfdtutOlcRKEdD1IUUDaoxLgRPkWNXZKYkQTm3F9Ni/R4EQaAy4MWB0KEqsOPpRtbAte5hMABIiVIl4XTYSh4yxriB7j7rceTWb668MH7XXSZkHIvW8qT4jZjev5qf5X69/G5Z7jgSIu5EZvGxlW1mOKvNhajSrq7kZplLU0cyFGYEe5e79ZrgvRJV0TRp0rzoNiJhmMsjqwXHnYmw3NTEtWE1V7c6MtntzNcXZIBkb5CHelFeHcc6b/fXJpo3DKKpk20AqWxiVcmKWGyDPD6vAIOjpybU5kNUxmPajK/Ke8vIcKg1Y0+fEZVJJLSyxz4NbgWdKM7tYrjS+M9svQ/u2tH9DDX6mecKokrDGf4QUQhvJyAz/r9va5a9JpgxkXhiOjyKGjsmz3XlfHzJmSfy1KjWShpaDYCK8A6L9qPkL/2x15TsvTtTJq/m4JqZ1nD6isbg/ZMYyzPNkSkoqLKlfsZc13EdLvPAp9FmAKlr2B1mVZ/+dcq5oUhMx7McrjQtQd/Siz3fg
DKIM-Signature: a=rsa-sha256; bh=pVYNiYPwts8OPZm88lYPZuZck+GDHxy3PqkZvH2BM44=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796665344; v=1;
 b=sEpT8mwae7kss4qtKyUxipMBLP7pQN06bFTuWqAfLJsAAfsfZItSv/lVlwCQMIABwjT45MNh
 LzHUPDKVq1WyyaFwIf4C6EnwmxrVtf6LYFYbdtUyJQXfegtIvXeT3oVaq7boafTkoNmclgH8GCQ
 PNevlH0jSRqoFoyfspFQbmxV0Mi+N3YWqKjio+xMQ4DZBzEXzDYCRPaiqaXI6de2kRPaVmNFqsc
 m1KVm/I1UnRcPCtObuyFybtlceT3diClVVJ2YDVoAXa/oOB4B8RUZEs/3wfU03nEzjb6L8spauT
 UqP7WFpvwcQi93he5iL+ANC1lsWKAsPUVuI1+VO83EX0A==
Received-SPF: pass client-ip=79.137.123.219; envelope-from=clg@kaod.org;
 helo=smtpout1.mo2.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 17:32, Bin Meng wrote:
> The board tests exercise 256-byte NOR pages but leave other programming
> geometries and Byte Program commands uncovered.
> 
> Add a common flash fixture with representative cases for a 64-byte
> EEPROM, a fixed 512-byte Spansion part, Atmel and SST byte-program
> devices, and both FS-S page configurations. Check aligned writes and
> the untouched following page. Exercise s25fl512s at 20 MiB with
> four-byte addresses, and check its 24-bit alias for unintended writes.
> 
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> ---
> 
>   tests/qtest/aspeed-smc-utils.h |  2 ++
>   tests/qtest/aspeed-smc-utils.c | 66 ++++++++++++++++++++++++++++++++++
>   tests/qtest/aspeed_smc-test.c  | 49 +++++++++++++++++++++++++
>   3 files changed, 117 insertions(+)
> 
> diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
> index e4f538e5794..b61cf8ec56e 100644
> --- a/tests/qtest/aspeed-smc-utils.h
> +++ b/tests/qtest/aspeed-smc-utils.h
> @@ -76,6 +76,8 @@ void aspeed_smc_test_read_jedec(const void *data);
>   void aspeed_smc_test_erase_sector(const void *data);
>   void aspeed_smc_test_erase_all(const void *data);
>   void aspeed_smc_test_write_page(const void *data);
> +void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
> +                                 uint32_t page_size, unsigned int addr_len);
>   void aspeed_smc_test_read_page_mem(const void *data);
>   void aspeed_smc_test_write_page_mem(const void *data);
>   void aspeed_smc_test_read_status_reg(const void *data);
> diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
> index 146332240d6..b71b1843f92 100644
> --- a/tests/qtest/aspeed-smc-utils.c
> +++ b/tests/qtest/aspeed-smc-utils.c
> @@ -401,6 +401,72 @@ void aspeed_smc_test_write_page(const void *data)
>       test_write_page(data, read_page);
>   }
>   
> +static void flash_write_addr(const AspeedSMCTestData *data, uint32_t addr,
> +                             unsigned int addr_len)
> +{
> +    for (int i = addr_len - 1; i >= 0; i--) {
> +        flash_writeb(data, 0, addr >> (i * 8));
> +    }
> +}
> +
> +void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
> +                                 uint32_t page_size, unsigned int addr_len)
> +{
> +    uint32_t offsets[] = { 0 };
> +
> +    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
> +    if (addr_len == 4) {
> +        spi_ctrl_start_user(data);
> +        flash_writeb(data, 0, EN_4BYTE_ADDR);
> +        spi_ctrl_stop_user(data);
> +    }
> +
> +    for (int test = 0; test < ARRAY_SIZE(offsets); test++) {
> +        uint32_t addr = data->page_addr + test * page_size * 3;
> +
> +        spi_ctrl_start_user(data);
> +        flash_writeb(data, 0, WREN);
> +        spi_ctrl_stop_user(data);
> +
> +        spi_ctrl_start_user(data);
> +        flash_writeb(data, 0, PP);
> +        flash_write_addr(data, addr + offsets[test], addr_len);
> +        for (uint32_t i = 0; i < page_size; i++) {
> +            uint32_t offset = (offsets[test] + i) % page_size;
> +
> +            flash_writeb(data, 0, 0xa5 ^ offset);
> +        }
> +        if (page_size == 1) {
> +            /* Extra bytes must not modify the byte or its neighbours */
> +            flash_writeb(data, 0, 0);
> +            flash_writeb(data, 0, 0);
> +        }
> +        spi_ctrl_stop_user(data);
> +
> +        spi_ctrl_start_user(data);
> +        flash_writeb(data, 0, READ);
> +        flash_write_addr(data, addr, addr_len);
> +        for (uint32_t i = 0; i < page_size; i++) {
> +            g_assert_cmphex(flash_readb(data, 0), ==, (uint8_t)(0xa5 ^ i));
> +        }
> +        for (uint32_t i = 0; i < page_size; i++) {
> +            g_assert_cmphex(flash_readb(data, 0), ==, 0xff);
> +        }
> +        spi_ctrl_stop_user(data);
> +
> +        if (addr_len == 4 && addr >= 0x1000000) {
> +            /* Catch truncation to a 24-bit address */
> +            spi_ctrl_start_user(data);
> +            flash_writeb(data, 0, READ);
> +            flash_write_addr(data, addr & 0xffffff, addr_len);
> +            for (uint32_t i = 0; i < page_size; i++) {
> +                g_assert_cmphex(flash_readb(data, 0), ==, 0xff);
> +            }
> +            spi_ctrl_stop_user(data);
> +        }
> +    }
> +}
> +
>   static void test_read_page_mem(const AspeedSMCTestData *test_data,
>                                  read_page_mem_fn reader)
>   {
> diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
> index 34010e283f2..b5ba981440a 100644
> --- a/tests/qtest/aspeed_smc-test.c
> +++ b/tests/qtest/aspeed_smc-test.c
> @@ -296,8 +296,49 @@ static void test_ast1040_evb(AspeedSMCTestData *data)
>                           data, aspeed_smc_test_write_page_qor);
>   }
>   
> +static void init_flash(AspeedSMCTestData *data, const char *model,
> +                       uint32_t page_addr, const char *options)
> +{
> +    *data = (AspeedSMCTestData) {
> +        .flash_base = 0x20000000,
> +        .spi_base = 0x1E620000,
> +        .page_addr = page_addr,
> +    };
> +    data->s = qtest_initf("-machine ast2500-evb,fmc-model=%s %s", model,
> +                         options ?: "");
> +}
> +
> +typedef struct FlashPageTestData {
> +    const char *model;
> +    uint32_t page_size;
> +    unsigned int addr_len;
> +    uint32_t page_addr;
> +    const char *options;
> +} FlashPageTestData;
> +
> +static void test_flash_page_program(const void *opaque)
> +{
> +    const FlashPageTestData *test = opaque;
> +    AspeedSMCTestData data;
> +
> +    init_flash(&data, test->model, test->page_addr, test->options);
> +    aspeed_smc_test_page_program(&data, test->page_size, test->addr_len);
> +    qtest_quit(data.s);
> +}
> +
>   int main(int argc, char **argv)
>   {
> +    static const FlashPageTestData page_program_models[] = {
> +        /* Exercise four-byte addressing at 20 MiB */
> +        { "s25fl512s", 512, 4, 0x1400000, NULL },
> +        { "at25128a-nonjedec", 64, 2, 0x1000, NULL },
> +        { "at26f004", 1, 3, 0x1000, NULL },
> +        { "sst25vf040b", 1, 3, 0x1000, NULL },
> +        { "s25fs512s", 256, 3, 0x1000,
> +          "-global s25fs512s.spansion-cr3nv=0x2" },
> +        { "s25fs512s", 512, 3, 0x1000,
> +          "-global s25fs512s.spansion-cr3nv=0x12" },
> +    };
>       AspeedSMCTestData palmetto_data;
>       AspeedSMCTestData ast2500_evb_data;
>       AspeedSMCTestData ast2600_evb_data;
> @@ -312,6 +353,14 @@ int main(int argc, char **argv)
>       test_ast2600_evb(&ast2600_evb_data);
>       test_ast1030_evb(&ast1030_evb_data);
>       test_ast1040_evb(&ast1040_evb_data);
> +
> +    for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
> +        const FlashPageTestData *test = &page_program_models[i];
> +        g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",
> +                                               test->model, test->page_size);
> +
> +        qtest_add_data_func(path, test, test_flash_page_program);
> +    }
>       ret = g_test_run();
>   
>       qtest_quit(palmetto_data.s);

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.



Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2CD606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=l+swR3wz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmbr-0001Tr-Mc; Wed, 16 Dec 2026 05:51:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xdmbo-0001Ms-R1
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:51:45 -0500
Received: from smtpout5.mo538.mail-out.ovh.net ([51.210.91.34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xdmbi-000834-C8
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:51:44 -0500
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net [79.137.60.223])
 by mo538.mail-out.ovh.net (Postfix) with ESMTPS id 4jq9hQ11xmz60fK;
 Wed, 16 Dec 2026 10:51:33 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net. [127.0.0.1])
 by director3.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Wed, 16 Dec 2026 10:51:33 +0000 (UTC)
Received: from mta3.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.43.206])
 by director3.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jq9hP4sp5z1xqN; Wed, 16 Dec 2026 10:51:33 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.2])
 (Authenticated sender: clg@kaod.org)
 by mta3.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 43FAB12E4475;
 Wed, 16 Dec 2026 10:51:33 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-107S001ac18410f-81c1-40f0-aa27-76bfc5a072bd,
 DB545A07BDB28B900FB8AB683097910688869C85) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.66.77.115
Message-ID: <724dabec-306e-4207-a3fb-0d04aec4504a@kaod.org>
Date: Wed, 16 Dec 2026 11:51:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/13] hw/net/ftgmac100: Disallow DMA transfers to IO
 memory
To: Thomas Huth <thuth@redhat.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, qemu-arm@nongnu.org
References: <20261215131924.618737-1-thuth@redhat.com>
 <20261215131924.618737-8-thuth@redhat.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261215131924.618737-8-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 7869195925133372561
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGK3MfqtYVFpPeYlexH6yyO+MT3jsFMeimRRinEET5qckquGqZLsdnNEPID9g5/AgeeKLGBTKwIVJimvkN6HCnk5fr+0u5zqZmtfqW4bTQQM4jkSpCyTX28yrbB/ihrfvP1K2W2PPTvIHY0diD26qjBx0ICaIDjBfIUYZxhWfvjhT2VWC+ef8J9fuRFsD87Q+QHqCDki+fMf0CQb+hTLnIyko3qazhX31etLNme75u+yn6ONlwHRMQlPGbyu9pDUozKbGhkNhtvDQObVy8Fd9m8aR8GT6TlmSql25VGZOZs5PW0ILc1sTfnIOto3QJzPisR8oP4CP3PV6XI0kcc848MIXiphmv+ARZE3FBM48Ntgb3KpMDjhj+qQvD5IJERKyvORcWxqDQrLgN5W5q46tumGPPWH1IzOXAskwuftmGoyoyQLSdLG3jDWcY3mBnZpKSRkrMAG4n819rkvBQ/StJTuXnh2n/Gy8+LgPbf1yOBp+CFsLvX43YmA0KGgo90sRnmlmof5fLyZqI+oNd2w9PqXu4cf4LAMb+NeS3uoKh0EjeQoICcf7m7z6vz9eSYBDItWkwfyaTujINkl3iTofCjpydz5kC0trik4xuMhWaoT4BkGOhjygEQBrR3dyI704A8FD3iqBtIv5BeGjBmvKdZWVViA1pYU5Ro7PT+1pwwkA
DKIM-Signature: a=rsa-sha256; bh=Ac0a8dXs7e8RFr4asd95rI0St8ZUVkZtFXNux6hVVSo=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1797418294; v=1;
 b=l+swR3wzs1v/B6GhoVdFHQ8kCWcZ4m7u8b3yVx0XBGScgJU2aUE4y+ULIpVx0ATmB8N13OtM
 trPfUcisXcV4zrCW9RrJbueMYaLGkKNghfeFDXcczXHm0ksEhpdZ5ihhQRU+psvz5E8t9tuYa/Y
 rFZmidG0tal9ATj+iVQLLE9ngJVzzV0U9RycW5ktjGdkLl5OBmv/ofcTcmgaVDvJlHwX3uBhoXO
 XZAStStznrMVCpwWTRe+EtDgw2idpeFGHkfW2HUwFrP9bZosTRXIFdm/T/bsGRq/BUHWfxB2KsY
 9RoznHnFrDjtzTsYg8BeEbmtWOzVHSEskNL4LnVuG77LQ==
Received-SPF: pass client-ip=51.210.91.34; envelope-from=clg@kaod.org;
 helo=smtpout5.mo538.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On 12/15/26 14:19, Thomas Huth wrote:
> There is no compelling reason that a NIC like the ftgmac100 can
> do DMA transfers into the IO memory of itself or other devices,
> so limit its transfers to plain memory now.
> 
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>   hw/net/ftgmac100.c | 16 ++++++++--------
>   1 file changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/hw/net/ftgmac100.c b/hw/net/ftgmac100.c
> index a53c840c372..fb21c6044e9 100644
> --- a/hw/net/ftgmac100.c
> +++ b/hw/net/ftgmac100.c
> @@ -468,7 +468,7 @@ static void do_phy_ctl(FTGMAC100State *s)
>   static int ftgmac100_read_bd(FTGMAC100Desc *bd, dma_addr_t addr)
>   {
>       if (dma_memory_read(&address_space_memory, addr,
> -                        bd, sizeof(*bd), MEMTXATTRS_UNSPECIFIED)) {
> +                        bd, sizeof(*bd), MEMTXATTRS_RAM_ONLY)) {
>           qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to read descriptor @ 0x%"
>                         HWADDR_PRIx "\n", __func__, addr);
>           return -1;
> @@ -489,7 +489,7 @@ static int ftgmac100_write_bd(FTGMAC100Desc *bd, dma_addr_t addr)
>       lebd.des2 = cpu_to_le32(bd->des2);
>       lebd.des3 = cpu_to_le32(bd->des3);
>       if (dma_memory_write(&address_space_memory, addr,
> -                         &lebd, sizeof(lebd), MEMTXATTRS_UNSPECIFIED)) {
> +                         &lebd, sizeof(lebd), MEMTXATTRS_RAM_ONLY)) {
>           qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to write descriptor @ 0x%"
>                         HWADDR_PRIx "\n", __func__, addr);
>           return -1;
> @@ -579,7 +579,7 @@ static void ftgmac100_do_tx(FTGMAC100State *s, uint64_t tx_ring,
>                                    FTGMAC100_TXDES2_TXBUF_BADR_HI(bd.des2));
>           }
>           if (dma_memory_read(&address_space_memory, buf_addr,
> -                            ptr, len, MEMTXATTRS_UNSPECIFIED)) {
> +                            ptr, len, MEMTXATTRS_RAM_ONLY)) {
>               qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to read packet @ 0x%x\n",
>                             __func__, bd.des3);
>               s->isr |= FTGMAC100_INT_AHB_ERR;
> @@ -1110,23 +1110,23 @@ static ssize_t ftgmac100_receive(NetClientState *nc, const uint8_t *buf,
>   
>               if (s->maccr & FTGMAC100_MACCR_RM_VLAN) {
>                   dma_memory_write(&address_space_memory, buf_addr, buf, 12,
> -                                 MEMTXATTRS_UNSPECIFIED);
> +                                 MEMTXATTRS_RAM_ONLY);
>                   dma_memory_write(&address_space_memory, buf_addr + 12,
>                                    buf + 16, buf_len - 16,
> -                                 MEMTXATTRS_UNSPECIFIED);
> +                                 MEMTXATTRS_RAM_ONLY);
>               } else {
>                   dma_memory_write(&address_space_memory, buf_addr, buf,
> -                                 buf_len, MEMTXATTRS_UNSPECIFIED);
> +                                 buf_len, MEMTXATTRS_RAM_ONLY);
>               }
>           } else {
>               bd.des1 = 0;
>               dma_memory_write(&address_space_memory, buf_addr, buf, buf_len,
> -                             MEMTXATTRS_UNSPECIFIED);
> +                             MEMTXATTRS_RAM_ONLY);
>           }
>           buf += buf_len;
>           if (size < 4) {
>               dma_memory_write(&address_space_memory, buf_addr + buf_len,
> -                             crc_ptr, 4 - size, MEMTXATTRS_UNSPECIFIED);
> +                             crc_ptr, 4 - size, MEMTXATTRS_RAM_ONLY);
>               crc_ptr += 4 - size;
>           }
>   

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.



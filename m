Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF4D606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpmqz2DE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYtq0-0003r5-SB; Wed, 02 Dec 2026 18:34:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYtpt-0003qG-BU
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 18:34:06 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYtpq-0000sJ-2y
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 18:34:04 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so8205397f8f.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 15:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796254440; x=1796859240; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AAKpIPx72XTqxx9fHT+DDEuDqfkuoi+84DXgKrt7YVs=;
 b=kpmqz2DEkh8aImqGACXX/Ig3FHaC6epUySQqMzEtzynoFKOTSt40BJjdHvBNjD4MRs
 TgWZsrS4VYXY0eyYPgBYFGSZcFAYj9nBW3EX1xFpenDA+fnh0WyI2Mr8UVydk8oW6ruo
 2qgSOh//V5Fy0P03mYj1jjMNZajps9w9+gTMZGfw5gGL5w4QIkLAkTUsY4bDdbKYAaUR
 DuHbCUC/WD323a4msSNTKTXzSIX2ijIWZb3ACTaGIU3mHfYO32MlJVGPbXCzJPNRFpcY
 +yarX041GeHNFIsIRWdkkyjgVpPPzCmG1VCS0/f46Aa4rbGeozh2sqaMSl+Yocutonu7
 89Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796254440; x=1796859240;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AAKpIPx72XTqxx9fHT+DDEuDqfkuoi+84DXgKrt7YVs=;
 b=VACBWb7TkfodroTk1wXC9kCNdu6XRCPM6tW1nCduRREKQNEpDB1PPG7yE1alAViovE
 Xi+g24ZupJuk81Cilr2I3Sxwe1oK/BtFyxHi4urCi/7eOoVpBFNIixx008Vz0UxxRyh2
 wR6Ll5Vq2D4mT2MRZZgsBm10u4+rnNUfFJSmyxxiccl0YQTHslNkpQMbtQ8G0um6LZa1
 MWCEus/0fwvbQSRXVDc+PaTBfGm+w5TP3J2shj5RRCnHA+N86saWHsTz5S4coN0oH7o6
 nHL7KqIxQ0u4XGOcCqX9+2SfUKA4L3lBqbdQsvfW7A9H3ZU5dMFX0QPQeNAdo1RV1/0r
 VtzQ==
X-Gm-Message-State: APuU4Z+VGJ4TOzCc77Ghk7nf69BEitTz+PvgjgX33PFNKVDjsac24osx
 WsXlmLqWInjz43hwdUrUgSkQYO8POj/cb8jEVf4CQ0Eupkp6txQ5X0/HzV5BZA==
X-Gm-Gg: AZFdTZfNbIQKQHer8eRgerCT1EyXcN02zqIOo4wb1sp3MUgkI9HeJ/fot5wvWTX7Dzs
 0K1ut+rWccqRlQo/Y3pjxuWMup7852rAHd6L7MhwkpU3S99kcTY8xNzE5Yk3wy472AWasmPAtsc
 mCtBKKMhdZAIQFb37PgIUgzrA5pNQjp7nQ7isx3QUQksWnbxeEIxCdZC/UVgG1UClAnIR5zjfvY
 ylF1LtjLtw2qZcP6T3tIm6tQpp+zSaPT02W57NVqbRlfuRycP28QFDokj6a0kfRISUov/yBkCCV
 c8wwWwxaUx078RAM4x28OeE1ypDQYkcmGINktlBncPY4/33XPqssNQc+uI4Z7CC8t00Sft1qWA3
 gINqaGNJYwGEU7chHyMLKyn92YyDeDhvdeWY16C73uUQkSPDM9OS9D/4havxSa2DIAnBisXjpX1
 4OJACWVdG9L01es4ZPvZgPD16c8hkPqqUM5QC9unfXA5RItPvB4l24Tuyx3UpV6LeUm3QG0iRvm
 8bdPSwbCGIIIFJ10Y/x9ZhlfbvIiLa7joiCYGxJiF8W8rRbNcTnEYjhpWzCLfDUxIQEaKQGOiYG
 5Cwk+Dg9vBEaWTJeQSvtCJxGPx/Wqw/o3mxIX6z3Ovk1UbNyQ5QmpxNJzn1cNQI6ROscQfz42bx
 hMzqNqZA5lZ5eeo/g84rD7dfvDZuYwNKj65IrV3DyHYbfd6Ve
X-Received: by 2002:a05:600c:4f4e:b0:4bb:6c71:b268 with SMTP id
 5b1f17b1804b1-4bb8882672fmr856211135e9.6.1796254440138; 
 Wed, 02 Dec 2026 15:34:00 -0800 (PST)
Received: from ehlo.thunderbird.net
 (dynamic-2a02-3100-1b5c-ec00-0128-5990-37f3-7336.310.pool.telefonica.de.
 [2a02:3100:1b5c:ec00:128:5990:37f3:7336])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0055020sm46399185e9.4.2026.12.02.15.33.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 15:33:59 -0800 (PST)
Date: Wed, 02 Dec 2026 23:33:58 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 =?ISO-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
CC: Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org,
 =?ISO-8859-1?Q?C=E9dric_Le_Goater?= <clg@kaod.org>, qemu-stable@nongnu.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH-for-11=2E2_2/9=5D_hw/sd/sdcard=3A_D?=
 =?US-ASCII?Q?o_not_write_data_to_write-protected_areas?=
In-Reply-To: <CAFEAcA9Ypr6tDQzJjU2Tu9=nMxOwh=RYDSMm4DfunpxYgwQMvA@mail.gmail.com>
References: <20261123225349.54981-1-philmd@oss.qualcomm.com>
 <20261123225349.54981-3-philmd@oss.qualcomm.com>
 <CAFEAcA9Ypr6tDQzJjU2Tu9=nMxOwh=RYDSMm4DfunpxYgwQMvA@mail.gmail.com>
Message-ID: <D3B0584C-CF4C-444E-ABEA-F937D0D72B12@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=shentey@gmail.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 24=2E November 2026 11:51:13 UTC schrieb Peter Maydell <peter=2Emaydell=
@linaro=2Eorg>:
>On Mon, 23 Nov 2026 at 22:55, Philippe Mathieu-Daud=C3=A9
><philmd@oss=2Equalcomm=2Ecom> wrote:
>>
>> WRITE_SINGLE_BLOCK (CMD24) and WRITE_MULTIPLE_BLOCK (CMD25) check
>> write protection when the command is received, set the WP_VIOLATION
>> status bit and enter the receiving-data state, relying on
>> sd_write_data() to ignore the data while WP_VIOLATION is set=2E
>>
>> However WP_VIOLATION is cleared on read: it is cleared when the R1
>> response of the write command is built, before any data is received=2E
>> The data is then committed to the backing image, bypassing:
>>
>> - the write protect groups (CMD28) for CMD24,
>> - the CSD TMP_WRITE_PROTECT / PERM_WRITE_PROTECT bits for CMD24
>>   and CMD25 (CMD25 only re-checks the write protect groups)=2E
>>
>> Introduce sd_wp_violation() and check it again when committing the
>> data=2E
>>
>> Cc: qemu-stable@nongnu=2Eorg
>> Fixes: a1bb27b1e98a ("SD card emulation (initial implementation)")
>> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss=2Equalcomm=2Ecom=
>
>> ---
>>  hw/sd/sd=2Ec | 23 ++++++++++++++++++-----
>>  1 file changed, 18 insertions(+), 5 deletions(-)
>>
>> diff --git a/hw/sd/sd=2Ec b/hw/sd/sd=2Ec
>> index 6b817f11c5d2=2E=2E04870c7b3962 100644
>> --- a/hw/sd/sd=2Ec
>> +++ b/hw/sd/sd=2Ec
>> @@ -1481,6 +1481,17 @@ static inline bool sd_wp_addr(SDState *sd, uint6=
4_t addr)
>>      return test_bit(sd_addr_to_wpnum(addr), sd->wp_group_bmap);
>>  }
>>
>> +/* Return true if writing at @addr violates a write protection */
>> +static bool sd_wp_violation(SDState *sd, uint64_t addr)
>> +{
>> +    /* Permanent or temporary write protection of the whole card */
>> +    if (sd->csd[14] & 0x30) {
>> +        return true;
>> +    }
>> +    /* Only SDSC cards support write protect groups */
>> +    return sd->size <=3D SDSC_MAX_CAPACITY && sd_wp_addr(sd, addr);
>> +}
>
>We could also call this from sd_cmd_WRITE_SINGLE_BLOCK(), I think
>(it currently has the same checks open-coded)=2E
>
>> +
>>  static void sd_lock_command(SDState *sd)
>>  {
>>      int erase, lock, clr_pwd, set_pwd, pwd_len;
>> @@ -2691,6 +2702,10 @@ static size_t sd_write_data(SDState *sd, const v=
oid *buf, size_t length)
>>      switch (sd->current_cmd) {
>>      case 24:  /* CMD24:  WRITE_SINGLE_BLOCK */
>>          if (sd_generic_write_data(sd, buf, &length)) {
>> +            if (sd_wp_violation(sd, sd->data_start)) {
>> +                sd->card_status |=3D WP_VIOLATION;
>> +                break;
>> +            }
>
>Is it correct to do this error check after calling
>sd_generic_write_data() rather than before ?
>
>>              /* TODO: Check CRC before committing */
>>              sd->state =3D sd_programming_state;
>>              sd_blk_write(sd, sd->data_start, sd->data_offset);
>> @@ -2714,11 +2729,9 @@ static size_t sd_write_data(SDState *sd, const v=
oid *buf, size_t length)
>>                                    sd->data_start, blk_len)) {
>>                  break;
>>              }
>> -            if (sd->size <=3D SDSC_MAX_CAPACITY) {
>> -                if (sd_wp_addr(sd, sd->data_start)) {
>> -                    sd->card_status |=3D WP_VIOLATION;
>> -                    break;
>> -                }
>> +            if (sd_wp_violation(sd, sd->data_start)) {
>> +                sd->card_status |=3D WP_VIOLATION;
>> +                break;
>
>This is inside the "if (sd->data_offset =3D=3D 0)" block, so we
>will only check for the first time around=2E Is that sufficient?
>I guess so, as we presumably abort the command on the error
>so can't come back in here for more data unless it succeeded
>the first time=2E

The `sd->data_offset =3D=3D 0` means we're at a block boundary=2E Once we =
decided to transfer the block, we skip the redundant check until we hit the=
 next block boundary which is guaranteed since we only transfer one byte at=
 a time=2E

This rests on the assumption that the block size can't change while (multi=
) block transfer is in progress=2E AFAICS the SD spec doesn't allow for CMD=
16 (set block length) to be issued during these phases, so this optimizatio=
n seems legal=2E

Best regards,
Bernhard

>
>>              }
>>          }
>>          sd->data[sd->data_offset++] =3D value[0];
>> --
>> 2=2E55=2E0
>
>thanks
>-- PMM
>


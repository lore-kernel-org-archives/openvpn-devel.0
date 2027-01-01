Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B339606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HSnJ9uRP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JcP3ls4N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dfc6zlxB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JgiThrX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wRjLsdwG6ovBrrl4ezdlWcTIqPH2JC2xJOfg2zsXdDU=; b=HSnJ9uRPvvfMln5ZC6GtLD0bb4
	Ti5Ogx7aiD8/4i7/olneXu5U5ZkTPKJ/OIjFls/Qz4CvF4Mfq3r8URJda2j3ORnxhP3ovzPqZL6BJ
	DsPXa2Z+4EIuhgNPKY6INfxCEaFh5F40nIV+wqb36S2mTdzNySabuCLO2uhpmF7rChQ8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjkqv-000000007yR-0jio;
	Fri, 01 Jan 2027 22:12:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjkqs-000000007yC-2NHO
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 22:11:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y4n+fXMTYotRCUnDk3zD+lDXugVxw+R/x4NcwzKJsYY=; b=JcP3ls4NiOUUJ98eTC53F8oV2J
 2EA1Isw40LQg8d9ylGLdCZsZi6y/qntzDUvKISIUlWZDWKWNAtLkJTjnYzUsjV6gzslrVU7b061nq
 EAadS0vlp+KbLeN2KzfWBT00Pskego8+YGE6+mjCDjSXKVVVzt4lZQhB5NBwKJOcr7+c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y4n+fXMTYotRCUnDk3zD+lDXugVxw+R/x4NcwzKJsYY=; b=dfc6zlxBBV76vpkeXJ9qkzgfqW
 4RbSfsleNmptfQakH95g0d9gfebpXkxlGWPiX7aYIJ+qSQcjvMW0xTZl7mFV+g940JrbAkLZNZ5tu
 hc2YpPyAZar1cGB1O9yCcFf3fJJk0nuV+IoCYGQZhpHeWCMQ24iC0XHpHVxz3RIs67u0=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjkqh-000000004Hf-1N2e for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 22:11:48 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so35717735e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 14:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798841501; x=1799446301; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=y4n+fXMTYotRCUnDk3zD+lDXugVxw+R/x4NcwzKJsYY=;
 b=JgiThrX5ElJmDKHtvupbvjeuAhIBLYIdU4Y+w5STpmGD2LmwtDaFAxARjDR3Vcro0U
 3uDUdDik3YsP0BGH98Ih7YVK97XNrOXp4jJ6/sm5pMEZUnovkjDmoMQt1L/ePnEoQ+ph
 +1DB4tAm60xb6g+UEkuzvB638SKoe0NGgGHBJEadEUM9l7P4gx9CkcX3lyo4zGQHQ4wk
 Obu4Husqy5ykSq8QIc8qbjZL+53i83v/HyWuSCORCWPkMHG1bduEHoyeUyd1AxFTjRY2
 Z7iC+BIQDlqzLCBLk8yd6gREiqKt33zlCpcwWfRmZvec8qv6PbG4o2arloGxeGJL1F21
 EcOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798841501; x=1799446301;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=y4n+fXMTYotRCUnDk3zD+lDXugVxw+R/x4NcwzKJsYY=;
 b=xLM/BxnZOf+Q9lSiJXmCx6J7MkZep6KVysdfdqP4q8hM3VJFgdKgA2coNB075oGhb2
 9BWAZyevdjfz8GZqieyE8N2pxsEjEcXYUu/pxwi0ahYvQQKwnAs71ST1/7lHzXk/UKNj
 MgfDK2vhR25ayvnRPAPjKPeU8WXF2JHp7oS6kAUjpyTM6gT1qCvpQmHyNCNKpkgQRcmI
 52Th4kPuBE6yLBs++gOLa6pKm3eBGLb4zU1JrNVrunG2F7XtGVY/liI8o21Afp8T8Bk1
 /3xX/viX2gJeth3rJsaN4TiQ7JrmRl8U9CkNmTJgfr8ecApqb0CxVbJcKlNYQTZuNlUD
 v+yw==
X-Forwarded-Encrypted: i=1;
 AL+hErHApUAPE6PuDrTRaQTGE+AfoXXCfwyVtjk2RoQ/3u7bDopXWYljf1KpWT69fMPuR6ZQTBjtmAFRkrl+H7fN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF6aeunn01h/s475QmXQf9dw3FTpATURh0ij/WPvzpuQMopwIFD
 /2s/gG379HqA6pnUrooQFgA4IwKeFvIsED51oO82mho1riv7+NQVRCrtR0McvZ7Ci9tNXMp8jkZ
 qCYN8v1UXb8KcGpbveep2IN5DdXALiOToa7oaNAAed5accNXr7+cVjwTUgm/DjOHxnbr8Vxbu29
 nJ4/Tthw==
X-Gm-Gg: AZFdTZfVcu1J0pwLIHr+44tpmc8NjOTZPHWxheD96ekoWL3dPkKtIqDjt8ADHcT0Iqv
 F8/WtUImyPOiWY+VbJ8fmKrHq2XdbiRrAneQLBUUVrBWS9EPHO3fDUOUFMDhRTl7PcJA7Su/YJ4
 M/JCIWZD/gTKm8KOEl2u3WH83mGrocE5mTCcsuf6j12YInQRID7QZ8DB/wz3EQV8fOf3ViQAdr9
 qsSXUmd7yUd4aJ6lU8c0dYVpq9WizOXyVP/a2Ru4gkvxT/iUthPg6RK8NwxeLhVOGmUU/8Ut8Uh
 4B5ZWxySi2koZoTcZ0Z+/0DcG9bFIWqYV9crs7rs0zNQ45iPbVwuIbqlKYUejbGtfQ2FiG28WPu
 1qoB4gOvAw+2RCOtA5zafBK4lQxkTBm+AZp2ck+uOgIOyK8al+xBHxo8JME72RLr5ALNFbAyxc2
 ZAQ7tWixzbT5mD7zSnhFRaRx+hf1iBntCMCrwczBMRpHPc3fsF6QhS4gOE34bfA0s0aZgHHmpxb
 F/NJSWBMoVRtwfY1fRQsznFxnWMjR4qv0krzTdcniRKdkeQCu4r2S7qKrZitmsAegvMx5+iTZIN
 ksy9hfH7+xKyVfDShydIbmzj1J3PNCiy6rOGZ6w4yNoToKjdu7dHCFNdVQgk7XeVIcHAOjlTSOK
 a1uO3b4ctgprm03YdSaroo6Er8VLAzPnwzQ6kirZFGY9KGHF8U6IN2TW820D+TmnCWmTocOY+De
 Wt8d+JloULcYhm6j4nDIRA6cpdBn76uMdPY/mA
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id
 5b1f17b1804b1-4bdcf85c88dmr545987475e9.2.1798841500624; 
 Fri, 01 Jan 2027 14:11:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm756015985e9.5.2027.01.01.14.11.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 14:11:40 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 22:11:39 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: 1111d8555ef5d4e608f105ed6a61d0f9c5e987a4
X-Gerrit-Comment-Date: Fri, 1 Jan 2027 22:11:39 +0000
In-Reply-To: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4b5c96deea17aca6293674cd5a806a6b7cf0e673-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xjkqh-000000004Hf-1N2e
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Align --tls-groups
 behaviour of other TLS backends with OpenSSL 3.5.0
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4094795518245374245=="
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4094795518245374245==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jFwHQM07TSU="; charset=UTF-8

--jFwHQM07TSU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Gert Doering, R=C4=83zvan Cojocaru=2E=


Arne Schwabe has posted comments on this change by Arne Schwabe=2E ( http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail )

Change subject: =
Align --tls-groups behaviour of other TLS backends with OpenSSL 3=2E5=2E0
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:=


(9 comments)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2501/comment/13045f59_e23b112e?usp=3Demail :
PS3, Line 11: OpenSSL 3=2E5=
=2E0=2E Also ignore * as keyshare indicate for improved
> Typo, should be "=
keyshare indicator"=2E
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/25=
01/comment/d06cf014_b79e3cb5?usp=3Demail :
PS3, Line 14: Change-Id: Ica34d9=
d921360af8ea7c20c299d68aab455e0d04
> The commit message is missing a Signed=
-off-by=2E
Done


File Changes=2Emd:

https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2501/comment/d469621a_ce1c98d4?usp=3Demail :
PS3, Line 61:      
> Tr=
ailing whitespace=2E
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501=
/comment/a4345e71_4ff14581?usp=3Demail :
PS3, Line 62:   Previously only on=
 OpenSSL 3=2E0+, unknown groups caused OpenVPN to 
> Trailing whitespace=2E=

Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/6850426d_fe=
89e408?usp=3Demail :
PS3, Line 63:   error out=2E Now all TLS backend will =
use that behaviour=2E Additionally,
> Typo" all TLS backends"=2E
Done


Fil=
e doc/man-sections/tls-options=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2501/comment/cab6d443_966eadfd?usp=3Demail :
PS3, Line 413:     Open=
SSL supports the ? prefix since 3=2E4 and the * prefix since 3=2E5=2E
> `?`=
 is actually supported since OpenSSL 3=2E3=2E0: [=E2=80=A6]
Great the man p=
age only lists it in 3=2E4=2E0=2E


File src/openvpn/ssl_mbedtls=2Ec:

http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/ab77cf25_042247f8?usp=
=3Demail :
PS3, Line 338:     ALLOC_ARRAY_CLEAR(ctx->groups, uint16_t, grou=
ps_count + 1)
> This is always allocated (unconditionally), so the added te=
st now leaks memory because it calls this [=E2=80=A6]
Yeah=2E I adjusted th=
e unit test=2E in the real program M_FATAL causes the program to exit, so i=
t is no concern there=2E I will add a cleanup method to the unit test=2E


=
File tests/unit_tests/openvpn/test_ssl=2Ec:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2501/comment/110a685a_af25d662?usp=3Demail :
PS3, Line 1157: #=
if !(defined(OPENSSL_VERSION) && OPENSSL_VERSION_NUMBER < 0x30400000L && OP=
ENSSL_VERSION_NUMBER >=3D 0x30000000L)
> The test here can be `0x30300000L`=
 and the comment changed to "3=2E3=2E0+"=2E
Done


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2501/comment/b8f44fcb_14652e38?usp=3Demail :
PS3, Line 1=
157: #if !(defined(OPENSSL_VERSION) && OPENSSL_VERSION_NUMBER < 0x30400000L=
 && OPENSSL_VERSION_NUMBER >=3D 0x30000000L)
> This fails with wolfSSL (AFA=
ICT neither `?` nor `*` are supported)=2E [=E2=80=A6]
Done



-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab=
455e0d04
Gerrit-Change-Number: 2501
Gerrit-PatchSet: 3
Gerrit-Owner: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Fri, 01 Jan 2=
027 22:11:39 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In=
-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--jFwHQM07TSU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Gert Doering, R=C4=83zvan Cojocaru=2E </p>
<p>Arne Sc=
hwabe has posted comments on this change by Arne Schwabe=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">View Chang=
e</a></p><p>9 comments:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2501/comment/13045f59_e23b112e?usp=3Demail">Patch Set #3, Line 11:</=
a> <code style=3D"font-family:monospace,monospace">OpenSSL 3=2E5=2E0=2E Als=
o ignore * as keyshare indicate for improved</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Typo, sh=
ould be &quot;keyshare indicator&quot;=2E</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/d06cf01=
4_b79e3cb5?usp=3Demail">Patch Set #3, Line 14:</a> <code style=3D"font-fami=
ly:monospace,monospace">Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d0=
4</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10=
px 0; padding: 0 10px;">The commit message is missing a Signed-off-by=2E</b=
lockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap=
: break-word;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;">=
<p>File Changes=2Emd:</p><ul style=3D"list-style: none; padding: 0;"><li st=
yle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/d469621a_c=
e1c98d4?usp=3Demail">Patch Set #3, Line 61:</a> <code style=3D"font-family:=
monospace,monospace">     </code></p><p><blockquote style=3D"border-left: 1=
px solid #aaa; margin: 10px 0; padding: 0 10px;">Trailing whitespace=2E</bl=
ockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2501/comment/a4345e71_4ff14581?usp=3Demail">Patch Set #3, Line 62=
:</a> <code style=3D"font-family:monospace,monospace">  Previously only on =
OpenSSL 3=2E0+, unknown groups caused OpenVPN to </code></p><p><blockquote =
style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Tra=
iling whitespace=2E</blockquote></p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"margin: 0; p=
adding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/6850426d_fe89e408?usp=3Demail=
">Patch Set #3, Line 63:</a> <code style=3D"font-family:monospace,monospace=
">  error out=2E Now all TLS backend will use that behaviour=2E Additionall=
y,</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 1=
0px 0; padding: 0 10px;">Typo&quot; all TLS backends&quot;=2E</blockquote><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File doc=
/man-sections/tls-options=2Erst:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment=
/cab6d443_966eadfd?usp=3Demail">Patch Set #3, Line 413:</a> <code style=3D"=
font-family:monospace,monospace">    OpenSSL supports the ? prefix since 3=
=2E4 and the * prefix since 3=2E5=2E</code></p><p><blockquote style=3D"bord=
er-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">`?` is actually =
supported since OpenSSL 3=2E3=2E0: [=E2=80=A6]</blockquote></p><p class=3D"=
blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Great the m=
an page only lists it in 3=2E4=2E0=2E</p></li></ul></li><li style=3D"margin=
: 0; padding: 0;"><p>File src/openvpn/ssl_mbedtls=2Ec:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2501/comment/ab77cf25_042247f8?usp=3Demail">Patch Set #3, Line 33=
8:</a> <code style=3D"font-family:monospace,monospace">    ALLOC_ARRAY_CLEA=
R(ctx-&gt;groups, uint16_t, groups_count + 1)</code></p><p><blockquote styl=
e=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This is=
 always allocated (unconditionally), so the added test now leaks memory bec=
ause it calls this [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Yeah=2E I adjusted the unit=
 test=2E in the real program M_FATAL causes the program to exit, so it is n=
o concern there=2E I will add a cleanup method to the unit test=2E</p></li>=
</ul></li><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/ope=
nvpn/test_ssl=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/110a685a_af25=
d662?usp=3Demail">Patch Set #3, Line 1157:</a> <code style=3D"font-family:m=
onospace,monospace">#if !(defined(OPENSSL_VERSION) &amp;&amp; OPENSSL_VERSI=
ON_NUMBER &lt; 0x30400000L &amp;&amp; OPENSSL_VERSION_NUMBER &gt;=3D 0x3000=
0000L)</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margi=
n: 10px 0; padding: 0 10px;">The test here can be `0x30300000L` and the com=
ment changed to &quot;3=2E3=2E0+&quot;=2E</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/b8f44fc=
b_14652e38?usp=3Demail">Patch Set #3, Line 1157:</a> <code style=3D"font-fa=
mily:monospace,monospace">#if !(defined(OPENSSL_VERSION) &amp;&amp; OPENSSL=
_VERSION_NUMBER &lt; 0x30400000L &amp;&amp; OPENSSL_VERSION_NUMBER &gt;=3D =
0x30000000L)</code></p><p><blockquote style=3D"border-left: 1px solid #aaa;=
 margin: 10px 0; padding: 0 10px;">This fails with wolfSSL (AFAICT neither =
`?` nor `*` are supported)=2E [=E2=80=A6]</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2501?usp=3Demail">change 2501</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2501?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0=
d04 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2501 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Fri, 01 Jan 2027 22:11:39 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div styl=
e=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none=
"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; =
</div>

</body></html>
--jFwHQM07TSU=--


--===============4094795518245374245==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4094795518245374245==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4094795518245374245==--


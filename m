Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6F3606A333
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eUAwm0wf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Spf3IEfq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gaot49K0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HJ7ZFsy0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RHKwujpN+lqYKLbiKTElwRAifFdzpX64giTDhn2lZdg=; b=eUAwm0wfYo5u3X6vk51GEzgnxf
	8m5wOet2evHjv2wo5jt5Yusf6HGMR/sBfoRf6si4Uv8FHMZNgG34YACzCXxNONPoJUc2d9LHGWQdW
	VvauS/JtJ6RmC/yqlKZqivz5qSge1MeTMuafoTW2FKPZ480j4CZwGlMU+swzU6bAxFYk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeutk-000000003wO-2LBw;
	Sat, 19 Dec 2026 13:54:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeutj-000000003wH-1oaJ
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 13:54:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pXLzOICmEVoPmiLCxC8kG8buw6mTv3BlB1bP9DJS6kY=; b=Spf3IEfqaX4UpBbhPsByHW0PIv
 AC9q8nRfnRwgMAxUtMjo8H/TAalRTWI+kXTGGxO3sNJPj/RtGnRHonpIxE1XeCs0eB2CHlyQAlXYC
 b9QAbrwizahqLKBzJ9yC4pFms20G8GTirRbmxUgn9xxTkDBArqlX/H66tIcDFFHQLo88=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pXLzOICmEVoPmiLCxC8kG8buw6mTv3BlB1bP9DJS6kY=; b=gaot49K0Q929xGCeKVcP36TE/x
 E3GjGTehoNY+buDHRhGQhTm/mOUvSOqoxWBZpGaAmciCwqiYXDQhZLYwtcH8ViHv8E4ycamS0x8L5
 o+iFM+5YEpG8mFbDs+RI2tqj0bFfU7D1hRgoCAeW1rCUfXolLItkhqYhD/4xh8+6LXdE=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeuti-000000006eB-2nVU for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 13:54:55 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so21506665e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 05:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797688488; x=1798293288; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pXLzOICmEVoPmiLCxC8kG8buw6mTv3BlB1bP9DJS6kY=;
 b=HJ7ZFsy0LL1DuVFsqc6I4T3faPhmT+7Oa6Wi/6M9f2lXir4nPfMP/FpLRorkPewW0o
 mtyu474ozkpwQ1PcGwaYeK5wJgbdjvL9FbSBqM8yWC8Mrb9ku/UhuQm0PAIlR5cUNimu
 9VSzm3ZeYehrvvScgh/CiVcSBmxiBPaDK8Rq7C9jPUfebBjhLpo++HVYA2dQPv859sek
 pZjQikN7KXksDnhbEqp4e9IEzqjFR5BobFm1H3oEx7BC/YeXEyfMh15r1OA3qZ7OkUCS
 M9lnlRQezTUcishM56DQjG8sdVIp/DklGKbraILPGDSlXsWFT3vgd8GOGUFSIhbV5rwA
 /dCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688488; x=1798293288;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pXLzOICmEVoPmiLCxC8kG8buw6mTv3BlB1bP9DJS6kY=;
 b=2LfTpTVRJU2AZ2jLRkDCPO6cwcs7KYolmEIe9G6gkOrxMAdRmqVu84n+bIzgVI3uo5
 W6jwTze2W8ifYpvtf6bF8Qvg328mhnXD8GbbKAfVN4vQH96jpY1jYOQbvBL7wbhyRpmv
 GSYS1rJwfkyVO53CxrvmplgGnuYoedv1ujehwSdxLAUlChOr63iOgfU8RVJhW5gfrvZH
 WTVauArd1kLFeA0l4FmRhyMY279BA2DTOPhvdSb+j/bi931kce0nXi1Q5GjJh764V+7v
 a5EZeO1CQ489Q6UkV2EX6OvdRIdKrC5BfefIo0HZXGIhwSvxo4CuZ2H89H7nTLkRx9+r
 nZNA==
X-Forwarded-Encrypted: i=1;
 AL+hErFoD1dLG3OvUf+4EGEf0cCP3PcOHq3eipu1RGiYfPVEODEMCoUcDyAV9B9MuLx/aCD9ewqbhMmbEdCTTGNg@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGE26e/0hYvzaQ3MPhv0qtrDQIOz21DOrsQ1/ij8fAlGcKE/EHz
 szaSRp7tscacGrtIVk0y1Xh1z63s3KLYek+jsohibDu9e4ft7+K9fKXoAQzQFen0HN1ScgCj07Y
 PH2ECuaqEd0AQsutZa+YjStuJ5nmFlkuS/ORhrziuWvfCQ5slkR7gJKV1CKeZwjlRyOWR6Ad5oa
 XP/6Sh9w==
X-Gm-Gg: AZFdTZciZlzhjviEk2WODs2emqFFUfdzsiR9zOLXJ7Np3Jc45wMByKuXb1dCbqhG1Yj
 a1Rk0CZgTUMO+rK2VrlhtEz7G8mcyfsFuifA9072xgcHtWRgg1eaeNn5hTnz57os1CmaDkAgnGg
 jsnDta54C9hoqBNE7et+wxHMhqHiAFy2j8rGrFrBGN4KFZfv5l75SW2yzLZiPVRvIlGCiexx0fH
 +3aW78hiDvknk1F2EyNalip/jbLK9xcWweZohZhiraCpQLxrKWICpsPfdxlsfP424mSlH3Bnp0/
 IniNqhVjxthe5+DVWa1Io5/YOPcJYISY3fp4i4/sDyvMLPIvBzgKcy34GjbtndtZ6f+l0PBYX8H
 Qh2uaohP05f9ieMwGAsegj14CkFOsI4V1iDkDiSsnEFy0yQRmYyJnPIPlmoCFe3Kl/P89qA2gtd
 JC5X2S6yNIl6kaYW6iNZcyMOykXoQ6/Kzlx0+ZZaoSu/uKA89p9ChcJ3p2p/ITGc60nZyetGTN8
 ae8F15fgZq2lncX1D32rUab3aMiRS7P97tR3NeQ1X9VEUMOOR1E8H4XhZdysknfqmyQk/CDytfi
 TxGS1jF/g0lb63JsBDHZVoLZuU8iirUN8j5CJvlRsf5puck9orhYXZIfoY2StdY+4a15YTU1vyL
 tgCzLJ9Aw7n39B14kBNOB7Y6UtZaDY/SUXINeswcSIz0/zec+IhnkxcQjmntb14tD3p89lcPWh1
 U3NP4TJViiS8ZPgDCbdOvjyQw4Ss1QndRnJZUsFKVqouId7m3hv3vdrN0dYds=
X-Received: by 2002:a05:600c:5397:b0:4bd:8131:517f with SMTP id
 5b1f17b1804b1-4bdb28c5d27mr26790905e9.21.1797688487986; 
 Sat, 19 Dec 2026 05:54:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm9127325e9.1.2026.12.19.05.54.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 05:54:47 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 13:54:47 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 65e5a79ef0ed9c6659a25b91310e75359f681360
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 13:54:47 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <569168b25c9ba718f31178bee05a4150d6e4c389-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeuti-000000006eB-2nVU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2871770071543906534=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2871770071543906534==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RU9h0XpilqI="; charset=UTF-8

--RU9h0XpilqI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hansaem Wi has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change=
 subject: Keep credential, key and config file contents out of stdio buffer=
s
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 2:

(3 comments)

Patch Set 3: buffer_read_from_file() does a single read(=
) into a ssize_t checked with <=3D 0=2E Following R=C4=83zvan's suggestion,=
 get_user_pass_cr() and read_config_file() now give stdio a 1 KiB buffer on=
 the stack (setvbuf(_IOFBF)) and clear it after fclose(), so reads stay buf=
fered for --client-config-dir and --client-connect files=2E Rerun: --enable=
-werror clean, unit tests (buffer, misc, user_pass, options_parse, ssl, aut=
h_token, tls_crypt, crypto) pass, clang-format clean, and the freed-block s=
can (auth file, --askpass, tls-crypt-v2 key files, inline config) finds no =
copies left by these three readers=2E

Patchset:

PS2: 
> this sounds like =
a good idea - I was worried about `read_config_file()` as well, and decided=
 to not  [=E2=80=A6]
Done in patch set 3 for both get_user_pass_cr() and re=
ad_config_file(), with a 1 KiB stack buffer cleared after fclose()=2E Thank=
s, R=C4=83zvan, for catching the per-connect ccd case=2E


File src/openvpn=
/buffer=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448/comment/072b4=
0b0_65458bed?usp=3Demail :
PS2, Line 1429:     }
> since we're not reading =
from a pipeline (where "you get the data in chunks" would be something to b=
e [=E2=80=A6]
Done, single read()=2E


https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2448/comment/8851410c_fea4fcf7?usp=3Demail :
PS2, Line 1430:     if =
(read_size =3D=3D 0)
> this should be `<=3D 0` then, and a `ssize_t`
Done=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea9=
1fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 2
=
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Sat, 19 Dec 2026 13:54:47 +0000
=
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Comment-In-Reply-To: Gert Doering <ger=
t@greenie=2Emuc=2Ede>

--RU9h0XpilqI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Hansaem Wi has posted comments on this change by Hansaem Wi=2E</p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">P=
atch Set 3: buffer_read_from_file() does a single read() into a ssize_t che=
cked with &lt;=3D 0=2E Following R=C4=83zvan&#39;s suggestion, get_user_pas=
s_cr() and read_config_file() now give stdio a 1 KiB buffer on the stack (s=
etvbuf(_IOFBF)) and clear it after fclose(), so reads stay buffered for --c=
lient-config-dir and --client-connect files=2E Rerun: --enable-werror clean=
, unit tests (buffer, misc, user_pass, options_parse, ssl, auth_token, tls_=
crypt, crypto) pass, clang-format clean, and the freed-block scan (auth fil=
e, --askpass, tls-crypt-v2 key files, inline config) finds no copies left b=
y these three readers=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2448?usp=3Demail">View Change</a></p><p>3 comments:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?tab=3Dcomments&amp;usp=3Demail=
">Patch Set #2:</a> </p><p><blockquote style=3D"border-left: 1px solid #aaa=
; margin: 10px 0; padding: 0 10px;">this sounds like a good idea - I was wo=
rried about `read_config_file()` as well, and decided to not  [=E2=80=A6]</=
blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">Done in patch set 3 for both get_user_pass_cr() and read_co=
nfig_file(), with a 1 KiB stack buffer cleared after fclose()=2E Thanks, R=
=C4=83zvan, for catching the per-connect ccd case=2E</p></li></ul></li><li =
style=3D"margin: 0; padding: 0;"><p>File src/openvpn/buffer=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2448/comment/072b40b0_65458bed?usp=3Demail">Patch Set #=
2, Line 1429:</a> <code style=3D"font-family:monospace,monospace">    }</co=
de></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0;=
 padding: 0 10px;">since we&#39;re not reading from a pipeline (where &quot=
;you get the data in chunks&quot; would be something to be [=E2=80=A6]</blo=
ckquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">Done, single read()=2E</p></li><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448/comment/8851410c_fea4fcf7?usp=3Demail">Pa=
tch Set #2, Line 1430:</a> <code style=3D"font-family:monospace,monospace">=
    if (read_size =3D=3D 0)</code></p><p><blockquote style=3D"border-left: =
1px solid #aaa; margin: 10px 0; padding: 0 10px;">this should be `&lt;=3D 0=
` then, and a `ssize_t`</blockquote></p><p class=3D"blocks" style=3D"white-=
space: pre-wrap; word-wrap: break-word;">Done=2E</p></li></ul></li></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?u=
sp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: S=
at, 19 Dec 2026 13:54:47 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No <=
/div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Comment=
-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body><=
/html>
--RU9h0XpilqI=--


--===============2871770071543906534==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2871770071543906534==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2871770071543906534==--


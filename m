Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887E1606A334
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jM7A/967;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EkLPM8mR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IvYt2HiW;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Bf6z4g3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eDs9G33sIMqVX5AjaMhIupFctBvKA+6500S/Jtx4kMI=; b=jM7A/967EHysi3NLNDuthEVC8w
	o+xntW7EY5OVRYFPIXCIOxk/yWAx4V+pZ8OzXXNDoe5xO+HkK9/rOXxOTx6OZUS0cC3dfb7uVlJ0t
	cjqG5JrGBsGVn/qaoktuLeBRljLFnkw9ZLhAOwSQbivGi7NmhytTd3wYLdUKRLXcbA74=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYLYO-000000007Eh-1KUP;
	Tue, 01 Dec 2026 10:57:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYLYM-000000007EZ-2Ntb
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 10:57:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rrf0MisBPH4rKa1r3WWce5OeO+LPpotcvrCBzzrbkZ4=; b=EkLPM8mRZZey3z4jiZ7HlEYhwv
 +9YPpqWFFsFkKs9NC3IeV5OW2oIwbfMuCRGXj8RwN9rruxIz+acnveHhoLmMUzguzfkKSLBpMobuI
 r8Uo949MO9hJ7y9XR49+3OGKhwm+ZaWenN+JCUlpDsf51s7GEswsT95mMNM2LEm8Uhy0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rrf0MisBPH4rKa1r3WWce5OeO+LPpotcvrCBzzrbkZ4=; b=IvYt2HiWppEx0BelVJrxu/EIKI
 kDTqt9v/jVSrHee6aOYN3AWZmU0EtRusNdIgj2gy5MrMwPfMDErHbiJio+Do4IM7LuDJ1/0YGuhgC
 Zg/mijMMCE2k+iX7oohA6nDbeenLaiKNbicl66yIpI6DgttcOAUH3I6t6zYM8Ww1CX9w=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYLYL-000000005Lm-1t4u for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 10:57:42 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so5974400f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 02:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796122655; x=1796727455; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rrf0MisBPH4rKa1r3WWce5OeO+LPpotcvrCBzzrbkZ4=;
 b=Bf6z4g3nG0vKvX8z3tjgt8GL3fH1umlko0HM4SfDX80MkSkfMW+8RTFeuud/2qLlW+
 HeL70Hm+vequXx7urfzA82078XZy0gLjSHQz2tKZvCQsjs4gpJvxQpDV3iVmL/DYk2Wi
 Kd4u/dTB8JSzld1ly86q8KMnJa9ya9AO+Sffqi7ske+c/xecwiS49fIdl577d3U1U9Ry
 iHBKzvfFcPQzfSdZT8C00Q/Y4J2U2AkXKO72qUKHOEJoZos08XG4HOI6WAMS3yZWcWKy
 TWO3cakSyFfhj9+z7JJxGkbdZkeB1Mxml7yTrx+5YJ9ZIiB8iLcdtq7Eg5eIIqYVLYp0
 cvKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122655; x=1796727455;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rrf0MisBPH4rKa1r3WWce5OeO+LPpotcvrCBzzrbkZ4=;
 b=IWyNhVuoKqgD8LVyBKA+8GQfZDJ1TqmxCPBbmG+/RMFjVxF+by1plS+BeY1mTrmI+n
 Hgqi5W+TLEMbQUM8gkd31xtz+aj8zNZ3DBMLpCBx9eN2WszDOIxXKPjEHd0nnWDSh1Vk
 OJv9Di404hJdLuHgjbiqi42CgejYq3W+JnUK+dfEe9nJ2LeZcK/CK3j/p3bP+wOPaVci
 MhW46T+FUU2g+eMw3n/BqBSzQhFWKJu8G6LpGIRmsdhs4A8PNTX16ydktZUu/RsCsoYq
 wohlCxoW452ABrnjg+NeTHqwCWSwwzRNVm47+//KNRLmzUJ1vIfBJ8mi28B4/vxveszz
 v5Ww==
X-Forwarded-Encrypted: i=1;
 AL+hErFvE3hEaHlaUcTx7Xl3+pzt0ZZ5quICTLuk27dA+BuP3N41UqwC6MRTOMmmRsTdiDQ1lX37pg5cJgB0hkKm@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+kGinDtrvWIB0xiKbtv6JQauOOLHYJKdX3cWkZMshD87TyOwgj
 imx90o56CrcUk9suTZQprrO3gvBn+/0EsAjP0CB8R87d2oQ20EwJj0/Cr0fyVaclWGmdBsgudv/
 54XXNH8BRKTwzztIupaewTMAVatpxKSaoite2QgjWGgnCWH4/EEyq9+e8anTE4HobtFBaq1jOcM
 7vpx6HqA==
X-Gm-Gg: AZFdTZcgsoKQRcCOyGX33AReN8RMh/U7nAknC/096TnTzl640/Mk9Arc6OQkkr7OoiT
 LkOn4qktlbGgrkt0gB8IPPEusg7Zv8a3S0PlBe/Zk0OMvQkD/dSmjA2wESSvJmVOqQk1BSmmt3F
 dkSLgIleniihLHq/SXRL1ecp71fwQFb+CwiQ0RHTp02Elt+XU/F1LSGAT2BP3wFAVqoUQ2UdfxG
 6I9VndN7K56oBXpVpPKWMUk8BdnKyw6gJiQTMBpUA0K71OOW141rkInBKaKBoT+2QIvqnbytB+Z
 WR0xo7PhyW0VDZ9TCPOFt6ybfAK1rXYLdnd656IchperuyaZa5up2zhIvWa3GBctMz1a62dMnKx
 W7+UfXtLU74cXbLQGKgiQz68xSv8eCGhXoyysHmCKGbp+j1qSPkEPVe0a7UD3+j/ECzxUyWVDL5
 y91AS+xoJav2+HfeNLc+5zan1xwxgUHwiof6lMGNk70Y0kPoVLoyZesfeuujDSAza+/Fd+LAPE3
 R4fHQsRvwP7xxH8yL0J9Pxr3qHKuEXlAVrQRhdQzloBqNN/fLJ846OSjkqN+rk6Gjr7S4LOBral
 Ax9SxhZbw/f9EC5oow43ywnUqdy+EchtzpgltVPW+ZTg3HatQPhxPtJyxzsCL/e0Wf4UBwXxa4o
 xguDViMhHh8/dWHSYBare4RNtp8/lk84wzGclSSEHTQdEE1GHN3gAcSrnRH5yslWfj5VTVJFMx3
 RXz+If8n8JPpYDqdwLwjYme/GFARDACM3MzoQ=
X-Received: by 2002:a05:6000:2902:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4bae2688342mr44107473f8f.6.1796122654616; 
 Tue, 01 Dec 2026 02:57:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dd55sm68484723f8f.30.2026.12.01.02.57.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:57:34 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 10:57:32 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4
X-Gerrit-Change-Number: 2037
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2037?usp=email>
X-Gerrit-Commit: 9aa7ba239411754b2fee8c60271aadcafef95d42
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 10:57:32 +0000
In-Reply-To: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
References: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDQzNzQ3MDAwLkk2OTU5Njc1MjRiYjllODM4ODdiOGMwN2QwZDA5YmFmZjZlNDFhY2Y0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <256e5e8c9ff0e64da892b116f9b24f27df2ec0a6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYLYL-000000005Lm-1t4u
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate the ACC protocol
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Name of user not set \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0427750788126693304=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0427750788126693304==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kNv3ICS7rPY="; charset=UTF-8

--kNv3ICS7rPY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Name of u=
ser not set #1000061 has posted comments on this change by Arne Schwabe=2E =
( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail )

Change sub=
ject: Add python scripts that demonstrate the ACC protocol
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 8:

(1 comment)

=
File sample/management/acc_sysinfo_client_demo=2Epy:

https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2037/comment/63a005d7_2ca5987d?usp=3Demail :
PS8, Lin=
e 133:         except asyncio=2ETimeoutError, OSError:
Hmm, this syntax (mu=
ltiple exceptions without parentheses) is only valid in Python 3=2E14+=2E W=
e should either add a comment that the code needs a specific Python version=
, or just change it to "except (asyncio=2ETimeoutError, OSError)"



-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I695967524bb9e83887b8c07d0=
d09baff6e41acf4
Gerrit-Change-Number: 2037
Gerrit-PatchSet: 8
Gerrit-Owner:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Name of user not set =
#1000061
Gerrit-CC: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <r=
alf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Tue, 01 Dec 2026 10:57:32 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: No

--kNv3ICS7rPY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Name of user not s=
et #1000061 has posted comments on this change by Arne Schwabe=2E</p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail">View C=
hange</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File sample/management/acc_sysinfo_c=
lient_demo=2Epy:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037/comment/63a005d7_2ca5=
987d?usp=3Demail">Patch Set #8, Line 133:</a> <code style=3D"font-family:mo=
nospace,monospace">        except asyncio=2ETimeoutError, OSError:</code></=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">Hmm, this syntax (multiple exceptions without parentheses) is only valid=
 in Python 3=2E14+=2E We should either add a comment that the code needs a =
specific Python version, or just change it to &quot;except (asyncio=2ETimeo=
utError, OSError)&quot;</p></li></ul></li></ul><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail">change 2037</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I695=
967524bb9e83887b8c07d0d09baff6e41acf4 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2037 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 8 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 Name of user not set #1000061 </div>
<div style=3D"display:none"> Gerrit-C=
C: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@m=
andelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Comment-Date: Tue, 01 Dec 2026 10:57:32 +0000 </div>
<div sty=
le=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:n=
one"> Gerrit-Has-Labels: No </div>

</body></html>
--kNv3ICS7rPY=--


--===============0427750788126693304==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0427750788126693304==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0427750788126693304==--

